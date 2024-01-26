From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/netboot: repair testing
Date: Fri, 26 Jan 2024 15:51:49 +0000
Message-ID: <228346.c1912286167@nixpkgs.nixlore.dev>
In-Reply-To: <228346@nixpkgs.nixlore.dev>
References: <228346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228346#issuecomment-1912286167
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * enable fine-grained override of each filesystem if they are not completely swapped
> 
> This one shouldn't be required anymore since you can set `virtualisation.fileSystems = lib.mkForce { }` now.

How does that work when you want to keep the virtualization filesystems, and you want to override yours? (remember: my usecase is a bit different from yours :P — I need the intelligence of qemu-vm.nix **and** the netboot mechanism)
