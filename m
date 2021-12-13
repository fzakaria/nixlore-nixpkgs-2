From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: new option unsafeDisableVersionCheck
Date: Mon, 13 Dec 2021 21:45:23 +0000
Message-ID: <150580.rc768146164@nixpkgs.nixlore.dev>
In-Reply-To: <150580.patch.bfdcf6aea714@nixpkgs.nixlore.dev>
References: <150580@nixpkgs.nixlore.dev> <150580.patch.bfdcf6aea714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150580#discussion_r768146164
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -115,6 +115,21 @@ in
> [...]
> +          This will disable the kernel version compatibility check of the ZFS
> +          kernel module that is normally in place. Hence this allows the user to
> +          compile (or at least attempt to compile) the ZFS kernel module against
> +          kernel versions that are not officially supported by upstream.
> +
> +          <emphasis>Caution</emphasis>: You are entering UNSUPPORTED
> +          territory. Here be dragons, pool corruption and data loss! You have
> +          been warned.

Highly doubt anyway will read this...
