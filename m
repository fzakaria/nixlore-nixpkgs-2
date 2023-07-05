From: "devholic" <devholic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter: add darwin support
Date: Wed, 05 Jul 2023 13:01:59 +0000
Message-ID: <210067.rc1253077064@nixpkgs.nixlore.dev>
In-Reply-To: <210067.rc1252967734@nixpkgs.nixlore.dev>
References: <210067@nixpkgs.nixlore.dev> <210067.rc1252967734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210067#discussion_r1253077064
X-GitHub-Login: devholic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
> @@ -158,7 +160,10 @@ let
>  in
>  (callPackage ./sdk-symlink.nix { }) (runCommandLocal "flutter-wrapped"
>  {
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [
> +    makeWrapper
> +    unzip

Removed `unzip`
