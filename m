From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micropro: init at 0.4
Date: Fri, 12 Jun 2020 07:34:25 +0000
Message-ID: <89689.rc439256377@nixpkgs.nixlore.dev>
In-Reply-To: <89689.patch.e46c68fd0e31@nixpkgs.nixlore.dev>
References: <89689@nixpkgs.nixlore.dev> <89689.patch.e46c68fd0e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89689#discussion_r439256377
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minipro/unstable.nix b/pkgs/development/tools/minipro/unstable.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, installShellFiles, which, fetchgit, git, pkg-config, libusb1 }:
> +stdenv.mkDerivation rec {
> +  pname = "minipro";
> +  version = "0.4dev";

Version naming convention for unstable git revs is `unstable-<date>`.
```suggestion
  version = "unstable-2020-04-18";
```
