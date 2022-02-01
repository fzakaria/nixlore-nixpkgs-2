From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Tue, 01 Feb 2022 23:17:55 +0000
Message-ID: <157756.rc797135686@nixpkgs.nixlore.dev>
In-Reply-To: <157756.patch.e67ee13da761@nixpkgs.nixlore.dev>
References: <157756@nixpkgs.nixlore.dev> <157756.patch.e67ee13da761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157756#discussion_r797135686
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/skeinjar.nix b/pkgs/development/python-modules/skein/skeinjar.nix
> @@ -4,9 +4,9 @@ let
>    skeinRepo = callPackage ./skeinrepo.nix { inherit src version; };
>  in
>  stdenv.mkDerivation rec {
> -  name = "skein-${version}.jar";
> +  pname = "skein.jar";

Shouldn't it be:
```suggestion
  pname = "skein";
```
