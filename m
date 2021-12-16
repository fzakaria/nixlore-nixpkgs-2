From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysdig: 0.27.1 -> 0.28.0
Date: Thu, 16 Dec 2021 17:37:12 +0000
Message-ID: <150996.rc770769873@nixpkgs.nixlore.dev>
In-Reply-To: <150996.patch.9235ba713203@nixpkgs.nixlore.dev>
References: <150996@nixpkgs.nixlore.dev> <150996.patch.9235ba713203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150996#discussion_r770769873
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
> @@ -1,39 +1,41 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, kernel, installShellFiles
> +{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, kernel, installShellFiles, pkg-config
>  , luajit, ncurses, perl, jsoncpp, libb64, openssl, curl, jq, gcc, elfutils, tbb, protobuf, grpc
>  }:
>  
>  with lib;
> +let
> +  libsRev = "2160111cd088aea9ae2235d3385ecb0b1ab6623c";

```suggestion
  # Compare with https://github.com/draios/sysdig/blob/dev/cmake/modules/falcosecurity-libs.cmake
  libsRev = "2160111cd088aea9ae2235d3385ecb0b1ab6623c";
```
