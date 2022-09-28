From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cool-retro-term 1.1.1 -> 1.2.0
Date: Wed, 28 Sep 2022 20:22:08 +0000
Message-ID: <191829.rc982827847@nixpkgs.nixlore.dev>
In-Reply-To: <191829.patch.d33d55c2b2c0@nixpkgs.nixlore.dev>
References: <191829@nixpkgs.nixlore.dev> <191829.patch.d33d55c2b2c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191829#discussion_r982827847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/cool-retro-term/default.nix b/pkgs/applications/terminal-emulators/cool-retro-term/default.nix
> @@ -1,22 +1,22 @@
>  { lib, stdenv, fetchFromGitHub, mkDerivation, qtbase, qtquick1, qmltermwidget
> -, qtquickcontrols, qtgraphicaleffects, qmake, nixosTests }:
> +, qtquickcontrols2, qtgraphicaleffects, qmake, nixosTests }:
>  
>  mkDerivation rec {
> -  version = "1.1.1";
> +  version = "1.2.0";
>    pname = "cool-retro-term";

```suggestion
  pname = "cool-retro-term";
  version = "1.2.0";
```
