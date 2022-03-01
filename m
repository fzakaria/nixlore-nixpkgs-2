From: "teoljungberg" <teoljungberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: 3.1.0 -> 3.1.1
Date: Tue, 01 Mar 2022 11:32:59 +0000
Message-ID: <162348.rc816688530@nixpkgs.nixlore.dev>
In-Reply-To: <162348.rc816675928@nixpkgs.nixlore.dev>
References: <162348@nixpkgs.nixlore.dev> <162348.rc816675928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162348#discussion_r816688530
X-GitHub-Login: teoljungberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -268,9 +268,9 @@ in {
> [...]
>  
>    ruby_3_1 = generic {
> -    version = rubyVersion "3" "1" "0" "";
> +    version = rubyVersion "3" "1" "1" "";
>      sha256 = {
> -      src = "sha256-UKBQTG7ctNYc5rjP292qlXBxlfqw7Ne16SZUsqlBKFQ=";
> +      src = "sha256-/m5Hgt6XRDl43bqLpL440iKqJNw+PwKmqOdwHA7rYZ0=";
>        git = "sha256-TcsoWY+zVZeue1/ypV1L0WERp1UVK35WtVtYPYiJh4c=";

That was it

```
% ./result/bin/ruby --version
ruby 3.1.1p18 (2022-02-18) [x86_64-darwin21]
```
