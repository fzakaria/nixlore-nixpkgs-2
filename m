From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tageditor: 3.3.10 -> 3.7.5
Date: Sat, 10 Sep 2022 09:03:12 +0000
Message-ID: <190151.rc967623400@nixpkgs.nixlore.dev>
In-Reply-To: <190151.patch.33b4303a8cda@nixpkgs.nixlore.dev>
References: <190151@nixpkgs.nixlore.dev> <190151.patch.33b4303a8cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190151#discussion_r967623400
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tagparser/default.nix b/pkgs/development/libraries/tagparser/default.nix
> @@ -1,29 +1,35 @@
>  { stdenv
> -, pkgs
> +, lib
>  , fetchFromGitHub
>  , cmake
> -, cpp-utilities
>  , zlib
> +, cpp-utilities

This change is not needed, please revert the order to make the diff smaller.
