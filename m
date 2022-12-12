From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.stdenv.hooks: add more tests
Date: Mon, 12 Dec 2022 10:22:06 +0000
Message-ID: <205623.rc1045642338@nixpkgs.nixlore.dev>
In-Reply-To: <205623.patch.aae20cf5c05f@nixpkgs.nixlore.dev>
References: <205623@nixpkgs.nixlore.dev> <205623.patch.aae20cf5c05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205623#discussion_r1045642338
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -1,29 +1,24 @@
> [...]
> -, fetchFromGitHub
> +, fetchurl
>  , autoreconfHook
>  , onigurumaSupport ? true
>  , oniguruma
>  }:
>  
> +# Note: do not use fetchpatch or fetchFromGitHub to keep this package available in __bootPackages

Same
