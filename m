From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell: 1.7.0 -> 1.7.1
Date: Tue, 30 Aug 2022 14:39:52 +0000
Message-ID: <188972.rc958572205@nixpkgs.nixlore.dev>
In-Reply-To: <188972.patch.372315edb828@nixpkgs.nixlore.dev>
References: <188972@nixpkgs.nixlore.dev> <188972.patch.372315edb828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188972#discussion_r958572205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/default.nix b/pkgs/development/libraries/hunspell/default.nix
> @@ -1,7 +1,7 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, ncurses, readline, autoreconfHook }:
> +{ lib, stdenv, fetchFromGitHub, ncurses, readline, autoreconfHook }:
>  
>  stdenv.mkDerivation rec {
> -  version = "1.7.0";
> +  version = "1.7.1";
>    pname = "hunspell";

```suggestion
  pname = "hunspell";
  version = "1.7.1";
```
