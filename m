From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: optionally disable overriding fileSystems
Date: Mon, 02 Oct 2023 09:17:54 +0000
Message-ID: <238847.rc1342457286@nixpkgs.nixlore.dev>
In-Reply-To: <238847.rc1342438572@nixpkgs.nixlore.dev>
References: <238847@nixpkgs.nixlore.dev> <238847.rc1342438572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238847#discussion_r1342457286
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -291,4 +291,10 @@ The module update takes care of the new config syntax and the data itself (user
>    can automatically format the root device by setting
>    `virtualisation.fileSystems."/".autoFormat = true;`.
>  
> +- The `qemu-vm.nix` module now supports disabling overriding `fileSystems` with
> +  `virtualisation.fileSystems`. This enables the user to boot VMs from
> +  "external" disk images not created by the qemu-vm module and using modularly
> +  set `fileSystems`. You can stop the qemu-vm module from overriding

Done
