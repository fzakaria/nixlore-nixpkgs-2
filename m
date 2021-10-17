From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bison: 3.7.6 -> 3.8.2
Date: Sun, 17 Oct 2021 17:10:35 +0000
Message-ID: <141210.rc730447005@nixpkgs.nixlore.dev>
In-Reply-To: <141210.rc730442665@nixpkgs.nixlore.dev>
References: <141210@nixpkgs.nixlore.dev> <141210.rc730442665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141210#discussion_r730447005
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/bison/default.nix b/pkgs/development/tools/parsing/bison/default.nix
> @@ -14,6 +14,10 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-BsnhO99+sk1M62tZIFpPZ8LH5yExGWREMP6C+9FKCrs=";
>    };
>  
> +  # gnulib relies on --host= to detect iconv() features on musl().
> +  # Otherwise tests fail due to incorrect unicode sumbol oconversion.

Updated `s/sumbol/symbol`.
