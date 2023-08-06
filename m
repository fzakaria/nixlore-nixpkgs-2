From: "mcdonc" <mcdonc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Importing the virtualisation/qemu-vm.nix module should not change the location that GRUB wants to put itself.
Date: Sun, 06 Aug 2023 00:24:02 +0000
Message-ID: <247413.c1666652853@nixpkgs.nixlore.dev>
In-Reply-To: <247413@nixpkgs.nixlore.dev>
References: <247413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247413#issuecomment-1666652853
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this was really just bad advice in the wiki.  I edited https://nixos.wiki/wiki/NixOS:nixos-rebuild_build-vm , removing any mention of importing ``qemu-vm.nix`` directly and using virtualsation.cores/memorySize, instead leaving behind only mentions of ``virtualisation.vmVariant.core/memorySize``

![nixvm](https://github.com/NixOS/nixpkgs/assets/125174/41906062-d32d-4977-bf25-332ae5ba202b)
