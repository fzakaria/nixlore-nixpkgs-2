From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Thu, 02 Dec 2021 23:17:19 +0000
Message-ID: <148186.c985078899@nixpkgs.nixlore.dev>
In-Reply-To: <148186@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#issuecomment-985078899
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The VM testing code also uses the `virtualisation` namespace, I wonder what it would take for that to reuse this. It should make sense.

https://github.com/NixOS/nixpkgs/blob/c4851c0d710c39e54d7ee0b8e522e136f290f09d/nixos/modules/virtualisation/qemu-vm.nix#L187

I also wonder if we ought to equate VM disk size and image disk size or not.

cc @tfc
