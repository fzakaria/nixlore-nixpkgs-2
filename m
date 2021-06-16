From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:07:50 +0000
Message-ID: <126993.rc652838471@nixpkgs.nixlore.dev>
In-Reply-To: <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r652838471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtwebkit-plugins/default.nix b/pkgs/development/libraries/qtwebkit-plugins/default.nix
> @@ -1,7 +1,8 @@
>  { lib, stdenv, fetchFromGitHub, qmake, qtwebkit, hunspell }:
>  
>  stdenv.mkDerivation {
> -  name = "qtwebkit-plugins-2017-01-25";
> +  pname = "qtwebkit-plugins";
> +  version = "2017-01-25";

```suggestion
  version = "unstable-2017-01-25";
```
