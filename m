From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sun, 03 Jan 2021 14:30:14 +0000
Message-ID: <105910.c753626062@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-753626062
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many ideas for the `list-generations` come from the [script that builds the grub-menu](https://github.com/NixOS/nixpkgs/blob/c14f14eeaf919c914e4dec2ce485a5bdc8dd4fec/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh). Maybe it would be worth, having one script that produces a description for a given generation so that grub, as well as the `list-generations` can utilize it?
