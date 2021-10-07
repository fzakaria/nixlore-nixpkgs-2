From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Thu, 07 Oct 2021 19:54:02 +0000
Message-ID: <140792.rc724487259@nixpkgs.nixlore.dev>
In-Reply-To: <140792.patch.da5e18f1b5c1@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.patch.da5e18f1b5c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r724487259
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -399,17 +429,21 @@ in
>            '';
>        };
>  
> -    virtualisation.pathsInNixDB =

Could you add a `mkRenamedOptionModule` for this?
The NixOS test modules are used out-of-tree in some projects.
