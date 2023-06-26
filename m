From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: add python3.pkgs.matplotlib
Date: Mon, 26 Jun 2023 13:37:08 +0000
Message-ID: <233451.rc1242206714@nixpkgs.nixlore.dev>
In-Reply-To: <233451.rc1242119392@nixpkgs.nixlore.dev>
References: <233451@nixpkgs.nixlore.dev> <233451.rc1242119392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233451#discussion_r1242206714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -9,14 +9,11 @@
>  # build-system
>  , pkg-config
>  , pybind11
> -, setuptools

you're assumption is correct. Maybe we can do a note for that in the next python-unstable run.

Changed that anyway and force pushed.
