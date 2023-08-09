From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prismlauncher: add some missing dependencies
Date: Wed, 09 Aug 2023 12:55:14 +0000
Message-ID: <238645.rc1288438987@nixpkgs.nixlore.dev>
In-Reply-To: <238645.patch.dc958682e934@nixpkgs.nixlore.dev>
References: <238645@nixpkgs.nixlore.dev> <238645.patch.dc958682e934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238645#discussion_r1288438987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
> @@ -61,14 +65,21 @@ symlinkJoin {
>          stdenv.cc.cc.lib
>        ]
>        ++ lib.optional gamemodeSupport gamemode.lib
> +      ++ lib.optional textToSpeechSupport flite
>        ++ additionalLibs;
>  
> +      programs = [

A more widely used name would be runtimeDeps
