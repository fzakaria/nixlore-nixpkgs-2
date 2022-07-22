From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbjni: init at 0.3.0
Date: Fri, 22 Jul 2022 00:23:41 +0000
Message-ID: <182286.rc927195049@nixpkgs.nixlore.dev>
In-Reply-To: <182286.rc927152065@nixpkgs.nixlore.dev>
References: <182286@nixpkgs.nixlore.dev> <182286.rc927152065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182286#discussion_r927195049
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fbjni/default.nix b/pkgs/development/libraries/fbjni/default.nix
> @@ -0,0 +1,54 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, fetchpatch
> +, openjdk

These seem to be aliased, and i would rather use openjdk

```
[17:23:03] jon@jon-desktop /home/jon/projects/nixpkgs (arcanist-php80)
$ nix-build -A openjdk
/nix/store/m2gxaicfdpfbxpxs5j0j0qrih4m677y1-openjdk-17.0.3+7
[17:23:15] jon@jon-desktop /home/jon/projects/nixpkgs (arcanist-php80)
$ nix-build -A jdk
/nix/store/m2gxaicfdpfbxpxs5j0j0qrih4m677y1-openjdk-17.0.3+7
```
