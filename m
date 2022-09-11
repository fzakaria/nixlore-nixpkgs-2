From: "thenonameguy" <thenonameguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 0.1.6 -> 0.1.11
Date: Sun, 11 Sep 2022 10:57:54 +0000
Message-ID: <190479.rc967805843@nixpkgs.nixlore.dev>
In-Reply-To: <190479.rc967690172@nixpkgs.nixlore.dev>
References: <190479@nixpkgs.nixlore.dev> <190479.rc967690172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190479#discussion_r967805843
X-GitHub-Login: thenonameguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -4,31 +4,31 @@ let
> [...]
> +      sha256 = "1pi9k5bipcgay8r2vppxclb5hiy7cf0fiwsn5xgjqgdsh1mwcpj7";
>      };
>  
>      aarch64-linux = {
>        arch = "aarch64";
>        shortName = "linux";
> -      sha256 = "3430f3ff456ee86ddb607a46ee937c9c1a02b8e4d2546de52b4493878f66afb8";
> +      sha256 = "14x31bbnm2yra0fxyy4c4r7y0q605m3q3c2dfkpd8w2jyqz8anh9";

Thanks, I was aware of that, but I was unsure how to trigger builds for other architectures other than my own.

Given the lazy evaluation of Nix I thought it wouldn't fail without that.
