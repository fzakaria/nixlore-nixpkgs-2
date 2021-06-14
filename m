From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl: add 3.3.x and remove 3.1.x
Date: Mon, 14 Jun 2021 17:39:18 +0000
Message-ID: <121644.rc651147596@nixpkgs.nixlore.dev>
In-Reply-To: <121644.patch.1591778f1f22@nixpkgs.nixlore.dev>
References: <121644@nixpkgs.nixlore.dev> <121644.patch.1591778f1f22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121644#discussion_r651147596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16976,12 +16976,12 @@ in
>    openvdb = callPackage ../development/libraries/openvdb {};
>  
>    inherit (callPackages ../development/libraries/libressl { })
> -    libressl_3_1

Please add a throw alias for this entry.
