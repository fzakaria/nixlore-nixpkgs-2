From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/installer/kexec/kexec-boot.nix: move into nixos/lib, expose `kexec` nixos/release.nix
Date: Fri, 10 Jun 2022 10:56:29 +0000
Message-ID: <177010.c1152238182@nixpkgs.nixlore.dev>
In-Reply-To: <177010@nixpkgs.nixlore.dev>
References: <177010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177010#issuecomment-1152238182
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks ok.

> rename

We could rename `system.build.netbootRamdisk` to `system.build.wholeOSRamdisk` and extract its dependencies into a similarly named module.
