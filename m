From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kaufkauflist:_2.2.0_=E2=86=92_3.0.0?=
Date: Sun, 01 Oct 2023 22:54:23 +0000
Message-ID: <258420.rc1342198919@nixpkgs.nixlore.dev>
In-Reply-To: <258420.patch.41a80a152ef4@nixpkgs.nixlore.dev>
References: <258420@nixpkgs.nixlore.dev> <258420.patch.41a80a152ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258420#discussion_r1342198919
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kaufkauflist/default.nix b/pkgs/applications/misc/kaufkauflist/default.nix
> @@ -1,31 +1,31 @@
> -{ lib, buildPackages, buildGoModule, fetchFromGitHub, esbuild, buildNpmPackage, fetchFromGitea }:
> +{ lib, buildPackages, fetchFromGitHub, buildNpmPackage, fetchFromGitea, nix-update-script}:

```suggestion
{ lib
, buildPackages
, fetchFromGitHub
, buildNpmPackage
, fetchFromGitea
, nix-update-script
}:
```

Small nit since the spacing is inconsistent
