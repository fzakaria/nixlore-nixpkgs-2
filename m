From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-autobackup: init at 3.1
Date: Sun, 12 Sep 2021 12:51:15 +0000
Message-ID: <135206.rc706833407@nixpkgs.nixlore.dev>
In-Reply-To: <135206.patch.cb2d0338dc8d@nixpkgs.nixlore.dev>
References: <135206@nixpkgs.nixlore.dev> <135206.patch.cb2d0338dc8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135206#discussion_r706833407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/zfs-autobackup/default.nix b/pkgs/tools/backup/zfs-autobackup/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, python3Packages }:
> +
> +let
> +  pythonPackages = python3Packages;
> +
> +in

Just use python3Packages everywhere.
