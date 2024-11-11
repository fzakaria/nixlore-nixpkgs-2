From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Mon, 11 Nov 2024 18:55:18 +0000
Message-ID: <241356.c2468834460@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-2468834460
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was also getting `mount: command not found` when trying to `nixos-install` from an x86 Arch linux onto an aarch64-linux drive.

Prefixing the `mount` commands (in the `nixos-enter` call) with `/run/current-system/sw/bin/` seems to have worked.
