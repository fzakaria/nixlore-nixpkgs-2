From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: use finalAttrs in all packages I maintain
Date: Tue, 19 Sep 2023 06:54:24 +0000
Message-ID: <255902.rc1329654143@nixpkgs.nixlore.dev>
In-Reply-To: <255902.rc1329110648@nixpkgs.nixlore.dev>
References: <255902@nixpkgs.nixlore.dev> <255902.rc1329110648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255902#discussion_r1329654143
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -57,14 +54,14 @@
>  , qtbase ? null
>  , qtsvg ? null
>  , qtscript ? null
> +, wrapQtAppsHook ? null

> `null` as default values for attrs in nixpkgs is legacy cruft.

Right, thanks!
