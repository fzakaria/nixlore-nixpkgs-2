From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: Add passthru, and change some pre/post hooks
Date: Fri, 03 Jun 2022 13:52:16 +0000
Message-ID: <175749.rc888966245@nixpkgs.nixlore.dev>
In-Reply-To: <175749.rc886910864@nixpkgs.nixlore.dev>
References: <175749@nixpkgs.nixlore.dev> <175749.rc886910864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175749#discussion_r888966245
X-GitHub-Login: alerque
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

> Adding things is easy.

I wasn't able to figure out a syntax that worked at all. Actually I think I did get the dependency added, but the dependency itself also failed to build when injected the way I was doing it.

My attempt is here: https://github.com/sile-typesetter/sile/issues/1388#issuecomment-1143413539
