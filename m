From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] proxmox-backup-client: 2.4.1 -> 3.0.1, some quality-of-life improvements
Date: Fri, 30 Jun 2023 13:52:09 +0000
Message-ID: <240559.rc1247891710@nixpkgs.nixlore.dev>
In-Reply-To: <240559.rc1246922633@nixpkgs.nixlore.dev>
References: <240559@nixpkgs.nixlore.dev> <240559.rc1246922633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240559#discussion_r1247891710
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/proxmox-backup-client/default.nix b/pkgs/applications/backup/proxmox-backup-client/default.nix
> @@ -1,24 +1,25 @@
>  {
> -  lib, fetchgit, rustPlatform, pkg-config, openssl, fuse3, libuuid, acl,
> -  libxcrypt, git, installShellFiles, sphinx, stdenv,
> +  lib, fetchgit, rustPlatform, pkg-config, openssl, fuse3, libuuid,
> +  acl, libxcrypt, git, installShellFiles, sphinx, stdenv, fetchpatch,
> +  testers, proxmox-backup-client,

Will do, thanks!
