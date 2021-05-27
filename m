From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piston-cli: 1.3.0 -> 1.4.1
Date: Thu, 27 May 2021 05:58:10 +0000
Message-ID: <124531.rc640309074@nixpkgs.nixlore.dev>
In-Reply-To: <124531.rc640221319@nixpkgs.nixlore.dev>
References: <124531@nixpkgs.nixlore.dev> <124531.rc640221319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124531#discussion_r640309074
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/piston-cli/default.nix b/pkgs/tools/misc/piston-cli/default.nix
> @@ -1,15 +1,15 @@
> -{ lib, python3Packages }:
> +{ lib, python39Packages }:

In `pkgs/top-level/all-packages.nix`:
```nix
  piston-cli = callPackage ../tools/misc/piston-cli { python3Packages = python39Packages; };
```
