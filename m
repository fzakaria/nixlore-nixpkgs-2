From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] indi: update and fix dependencies
Date: Thu, 28 Jul 2022 23:46:57 +0000
Message-ID: <176839.rc932759060@nixpkgs.nixlore.dev>
In-Reply-To: <176839.patch.bf74baa87a65@nixpkgs.nixlore.dev>
References: <176839@nixpkgs.nixlore.dev> <176839.patch.bf74baa87a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176839#discussion_r932759060
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fxload/default.nix b/pkgs/os-specific/linux/fxload/default.nix
> @@ -1,22 +1,15 @@
> -{lib, stdenv, fetchurl}:
> +{lib, stdenv, fetchgit}:
>  
>  stdenv.mkDerivation rec {
>    pname = "fxload";
> -  version = "2002.04.11";
> +  version = "2013-01-03";

Please update the commit message as well.

```suggestion
  version = "unstable-2013-01-03";
```
