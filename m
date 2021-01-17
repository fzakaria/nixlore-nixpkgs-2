From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed broken swiftshader
Date: Sun, 17 Jan 2021 17:47:18 +0000
Message-ID: <109653.rc559214666@nixpkgs.nixlore.dev>
In-Reply-To: <109653.patch.d81a8e1d85ad@nixpkgs.nixlore.dev>
References: <109653@nixpkgs.nixlore.dev> <109653.patch.d81a8e1d85ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109653#discussion_r559214666
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/swiftshader/default.nix b/pkgs/development/libraries/swiftshader/default.nix
> @@ -1,17 +1,17 @@
> -{ stdenv, fetchgit, python3, cmake, jq, libX11, libXext }:
> +{ stdenv, fetchgit, python3, cmake, jq, libX11, libXext, zlib }:
>  
>  stdenv.mkDerivation rec {
>    pname = "swiftshader";
> -  version = "2020-06-17";
> +  version = "2021-01-17";

```suggestion
  version = "unstable-2021-01-17";
```
