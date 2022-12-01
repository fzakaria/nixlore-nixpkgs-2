From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Thu, 01 Dec 2022 12:53:29 +0000
Message-ID: <166858.rc1037073594@nixpkgs.nixlore.dev>
In-Reply-To: <166858.patch.29e435f09885@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev> <166858.patch.29e435f09885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#discussion_r1037073594
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -1,39 +1,11 @@
> [...]
> -  pname = "lxd";
> +{ lib, hwdata, pkg-config, lxc, buildGoModule, fetchurl, makeWrapper, acl, rsync
> +, gnutar, xz, btrfs-progs, gzip, dnsmasq, attr, squashfsTools, iproute2
> +, iptables, libcap, dqlite, raft-canonical, sqlite-replication, udev
> +, writeShellScriptBin, apparmor-profiles, apparmor-parser, criu, bash
> +, callPackage, installShellFiles, linkFarm, qemu_kvm, qemu-utils, OVMFFull
> +, nixosTests, useQemu ? true }:
> +let

please revert the formatting changes
