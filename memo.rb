require "csv" # CSVファイルを扱うためのライブラリを読み込んでいます
require 'io/console'

puts "1 → 新規でメモを作成する / 2 → 既存のメモを編集する"

memo_type = gets.to_i # ユーザーの入力値を取得し、数字へ変換しています

# if文を使用して続きを作成していきましょう。
# 「memo_type」の値（1 or 2）によって処理を分岐させていきましょう。

if memo_type == 1
    puts "拡張子を除いたファイルを入力してください"
    file_name = gets.chomp
    puts "メモしたい内容を記入してください"
    puts "完了したらCtrl+ｚをおします"
    memo_naiyou = $stdin.read
    CSV.open("#{file_name}.csv",'w') do |csv|
        csv<< [memo_naiyou]
    end
elsif memo_type == 2
    puts "拡張子を除いた既存のファイルを入力してください"
    file_name_d = gets.chomp
    puts "現在の内容は"
    puts CSV.read("#{file_name_d}.csv")
    puts "となっております。追記内容を入力してください。完了したらCtrl+ｚをおします"
    henkou_naiyou = $stdin.read
    CSV.open("#{file_name_d}.csv",'a') do |csv|
        csv<< [henkou_naiyou]
    end

else
    puts "1か2を半角で選択してください"
end

