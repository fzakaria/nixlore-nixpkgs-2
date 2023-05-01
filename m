From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm: support TPM usecases
Date: Mon, 01 May 2023 00:23:38 +0000
Message-ID: <229035.rc1181324521@nixpkgs.nixlore.dev>
In-Reply-To: <229035.rc1181159747@nixpkgs.nixlore.dev>
References: <229035@nixpkgs.nixlore.dev> <229035.rc1181159747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229035#discussion_r1181324521
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -796,6 +796,42 @@ in
>        };
>      };
>  
> +    virtualisation.tpm = {

A driver-less implementation could be provided by modifying the QEMU run script and adding a parallel program to run `swtpm` actually.
