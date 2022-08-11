From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.recursivePthLoader: fix cross compilation
Date: Thu, 11 Aug 2022 20:14:35 +0000
Message-ID: <185635.rc943897739@nixpkgs.nixlore.dev>
In-Reply-To: <185635.patch.c1b8900cb9b5@nixpkgs.nixlore.dev>
References: <185635@nixpkgs.nixlore.dev> <185635.patch.c1b8900cb9b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185635#discussion_r943897739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/recursive-pth-loader/default.nix b/pkgs/development/python-modules/recursive-pth-loader/default.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation {
>  
>    patchPhase = "cat ${./sitecustomize.py} > sitecustomize.py";

This should be postPatch
