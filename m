From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piston-cli: 1.3.0 -> 1.4.1
Date: Thu, 27 May 2021 01:11:56 +0000
Message-ID: <124531.rc640221319@nixpkgs.nixlore.dev>
In-Reply-To: <124531.patch.fdb7d68afe98@nixpkgs.nixlore.dev>
References: <124531@nixpkgs.nixlore.dev> <124531.patch.fdb7d68afe98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124531#discussion_r640221319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/piston-cli/default.nix b/pkgs/tools/misc/piston-cli/default.nix
> @@ -1,15 +1,15 @@
> -{ lib, python3Packages }:
> +{ lib, python39Packages }:

Please overwrite the passed in python3Packages.
