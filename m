From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terminus_font: make possible to use variants
Date: Fri, 25 Nov 2022 16:57:18 +0000
Message-ID: <190593.rc1032605401@nixpkgs.nixlore.dev>
In-Reply-To: <190593.rc989211453@nixpkgs.nixlore.dev>
References: <190593@nixpkgs.nixlore.dev> <190593.rc989211453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190593#discussion_r1032605401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/terminus-font/default.nix b/pkgs/data/fonts/terminus-font/default.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchurl, python3
>  , bdftopcf, mkfontscale
> +, variants ? []

see https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/themes/matcha/default.nix for an example
