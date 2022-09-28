From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cool-retro-term 1.1.1 -> 1.2.0
Date: Wed, 28 Sep 2022 20:20:51 +0000
Message-ID: <191829.rc982826827@nixpkgs.nixlore.dev>
In-Reply-To: <191829.patch.551fa1fe57fb@nixpkgs.nixlore.dev>
References: <191829@nixpkgs.nixlore.dev> <191829.patch.551fa1fe57fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191829#discussion_r982826827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qmltermwidget/default.nix b/pkgs/development/libraries/qmltermwidget/default.nix
> @@ -1,28 +1,20 @@
>  { lib, stdenv, fetchFromGitHub, qtbase, qtquick1, qmake, qtmultimedia, utmp, fetchpatch }:
>  
>  stdenv.mkDerivation {
> -  version = "2018-11-24";
> +  version = "2022-09-16";
>    pname = "qmltermwidget-unstable";

```suggestion
  pname = "qmltermwidget-unstable";
  version = "unstable-2022-09-16";
```
