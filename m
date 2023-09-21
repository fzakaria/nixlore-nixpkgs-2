From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages: Add HP-Vendor kernel module
Date: Thu, 21 Sep 2023 19:52:03 +0000
Message-ID: <210615.rc1333535792@nixpkgs.nixlore.dev>
In-Reply-To: <210615.patch.e4b9ea54d1b3@nixpkgs.nixlore.dev>
References: <210615@nixpkgs.nixlore.dev> <210615.patch.e4b9ea54d1b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210615#discussion_r1333535792
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hp-vendor/default.nix b/pkgs/os-specific/linux/hp-vendor/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, stdenv, fetchFromGitHub, kernel }:
> +stdenv.mkDerivation rec {
> +  name = "hp-vendor-${version}-${kernel.version}";
> +  version = "master_jammy";

```suggestion
  pname = "pop-hp-vendor";
  version = "unstable-REPLACE";
```

Would be good if the pname and attr would include pop `pop-hp-vendor
or if this is something for system76 then that instead of popo
