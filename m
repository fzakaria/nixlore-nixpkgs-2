From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/users-groups: move home dir creation to systemd tmpfiles
Date: Mon, 19 Feb 2024 07:57:56 +0000
Message-ID: <223932.rc1494138308@nixpkgs.nixlore.dev>
In-Reply-To: <223932.patch.ef2774304085@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev> <223932.patch.ef2774304085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932#discussion_r1494138308
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -362,6 +362,8 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
>  - `boot.initrd.luks.device.<name>` has a new `tryEmptyPassphrase` option, this is useful for OEM's who need to install an encrypted disk with a future settable passphrase
> 
> +- `users.users.<name>.home` directories are created with systemd tmpfiles rules instead of activation scripts. This fixes a bug where home directories were not created when home directories were on a separate mount. (See issue [#6481](https://github.com/NixOS/nixpkgs/issues/6481))
> +

Should be moved to new release notes.
