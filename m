From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utahfs: init at 1.0
Date: Fri, 03 Jul 2020 18:07:08 +0000
Message-ID: <91060.rc449673956@nixpkgs.nixlore.dev>
In-Reply-To: <91060.patch.cd31f0d503e6@nixpkgs.nixlore.dev>
References: <91060@nixpkgs.nixlore.dev> <91060.patch.cd31f0d503e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91060#discussion_r449673956
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/utahfs/default.nix b/pkgs/applications/networking/utahfs/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoPackage, lib, fetchFromGitHub }:

```suggestion
{ lib, buildGoPackage, fetchFromGitHub }:
```
`stdenv` is not used
