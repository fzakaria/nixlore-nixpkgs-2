From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: expose EFI prefixes and refactor qemu-vm with it
Date: Mon, 22 Aug 2022 15:42:28 +0000
Message-ID: <187887.rc951596645@nixpkgs.nixlore.dev>
In-Reply-To: <187887.rc951588806@nixpkgs.nixlore.dev>
References: <187887@nixpkgs.nixlore.dev> <187887.rc951588806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187887#discussion_r951596645
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -62,10 +68,21 @@ edk2.mkDerivation projectDscPath {
>  
>    dontPatchELF = true;
>  
> +  passthru.getEfiPrefix = platform:

Right, I think it's definitely better to go with your suggestion. We can always do more complicated stuff later.
