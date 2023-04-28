From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: offer Linux kernel DRM circumvention option to enable ZFS on 6.2+
Date: Fri, 28 Apr 2023 11:13:16 +0000
Message-ID: <227165.rc1180282016@nixpkgs.nixlore.dev>
In-Reply-To: <227165.rc1180278284@nixpkgs.nixlore.dev>
References: <227165@nixpkgs.nixlore.dev> <227165.rc1180278284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227165#discussion_r1180282016
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-6.2.nix b/pkgs/os-specific/linux/kernel/linux-6.2.nix
> @@ -1,4 +1,4 @@
> -{ lib, buildPackages, fetchurl, perl, buildLinux, nixosTests, ... } @ args:
> +{ lib, buildPackages, fetchurl, perl, buildLinux, nixosTests, fetchpatch, ... } @ args:

Correct
