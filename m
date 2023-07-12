From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: add support for plugins on darwin
Date: Wed, 12 Jul 2023 12:28:08 +0000
Message-ID: <242562.rc1261104361@nixpkgs.nixlore.dev>
In-Reply-To: <242562.r1526239761@nixpkgs.nixlore.dev>
References: <242562@nixpkgs.nixlore.dev> <242562.r1526239761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242562#discussion_r1261104361
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/darwin.nix b/pkgs/applications/editors/jetbrains/darwin.nix
> @@ -19,8 +19,9 @@ let
>    loname = lib.toLower productShort;
>  in
>  stdenvNoCC.mkDerivation {
> -  inherit pname meta src version plugins;
> +  inherit pname src version plugins product;

why are you adding product here?
