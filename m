From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvdb: 7.0.0 -> 9.1.0
Date: Mon, 04 Jul 2022 19:54:19 +0000
Message-ID: <180144.rc913247025@nixpkgs.nixlore.dev>
In-Reply-To: <180144.patch.7644980e1dda@nixpkgs.nixlore.dev>
References: <180144@nixpkgs.nixlore.dev> <180144.patch.7644980e1dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180144#discussion_r913247025
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvdb/default.nix b/pkgs/development/libraries/openvdb/default.nix
> @@ -1,32 +1,22 @@
> [...]
> -    sourceRoot=$(echo */openvdb)
> -  '';
> -
> -  installTargets = [ "install_lib" ];
> -
> -  enableParallelBuilding = true;
> -
>    buildFlags = [

```suggestion
```
Not needed for cmake
