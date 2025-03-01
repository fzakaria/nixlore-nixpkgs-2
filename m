From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: generate BLS entries
Date: Sat, 01 Mar 2025 05:48:05 +0000
Message-ID: <95901.rc1976312321@nixpkgs.nixlore.dev>
In-Reply-To: <95901.patch.435a72e46910@nixpkgs.nixlore.dev>
References: <95901@nixpkgs.nixlore.dev> <95901.patch.435a72e46910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95901#discussion_r1976312321
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -756,6 +760,16 @@ in
>  
>        environment.systemPackages = mkIf (grub != null) [ grub ];
>  
> +      # Link /boot under /run/boot-loder-entries to make

typo: loder -> laoder
