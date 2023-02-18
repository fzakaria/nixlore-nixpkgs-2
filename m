From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Sat, 18 Feb 2023 13:35:08 +0000
Message-ID: <215689.rc1111028605@nixpkgs.nixlore.dev>
In-Reply-To: <215689.patch.aad02ff7be7e@nixpkgs.nixlore.dev>
References: <215689@nixpkgs.nixlore.dev> <215689.patch.aad02ff7be7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215689#discussion_r1111028605
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2021_8.nix b/pkgs/development/libraries/tbb/2021_8.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, fetchpatch
> +, cmake
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
gcc11Stdenv.mkDerivation rec {
```
