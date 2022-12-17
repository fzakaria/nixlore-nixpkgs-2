From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile 0.14.7
Date: Sat, 17 Dec 2022 10:25:04 +0000
Message-ID: <206284.rc1051380737@nixpkgs.nixlore.dev>
In-Reply-To: <206284.rc1050535903@nixpkgs.nixlore.dev>
References: <206284@nixpkgs.nixlore.dev> <206284.rc1050535903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206284#discussion_r1051380737
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -65,13 +65,12 @@ stdenv.mkDerivation rec {
>      harfbuzz
>      icu
>      fontconfig
> +    libarchive
>      libiconv
> +    poppler_utils

> The selfcheck has no font or other crazy dependencies and is all distros should probably be running.

I agree.
