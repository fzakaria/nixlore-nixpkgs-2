From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblinphone: fix build
Date: Mon, 02 Oct 2023 21:07:11 +0000
Message-ID: <258637.rc1343165518@nixpkgs.nixlore.dev>
In-Reply-To: <258637.patch.c42909d342e2@nixpkgs.nixlore.dev>
References: <258637@nixpkgs.nixlore.dev> <258637.patch.c42909d342e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258637#discussion_r1343165518
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblinphone/default.nix b/pkgs/development/libraries/liblinphone/default.nix
> @@ -41,6 +38,7 @@ stdenv.mkDerivation rec {
>      "-DENABLE_STATIC=NO" # Do not build static libraries
>      "-DENABLE_UNIT_TESTS=NO" # Do not build test executables
>      "-DENABLE_STRICT=NO" # Do not build with -Werror
> +    "-DENABLE_QRCODE=NO" # Do not work with zxing-cpp 2

```suggestion
    "-DENABLE_QRCODE=NO" # Does not build with zxing-cpp 2
```
