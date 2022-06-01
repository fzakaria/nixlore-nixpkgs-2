From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: Add passthru, and change some pre/post hooks
Date: Wed, 01 Jun 2022 14:57:12 +0000
Message-ID: <175749.rc886910864@nixpkgs.nixlore.dev>
In-Reply-To: <175749.patch.af0278308ae5@nixpkgs.nixlore.dev>
References: <175749@nixpkgs.nixlore.dev> <175749.patch.af0278308ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175749#discussion_r886910864
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -9,13 +9,15 @@
>  , icu
>  , fontconfig
>  , lua
> +# Use this to override the lua environment used by sile
> +, luaEnv ? null

can't you set the correct luaEnv as default instead ?
