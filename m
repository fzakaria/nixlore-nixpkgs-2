From: "YBeaugnon" <YBeaugnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: hooks support
Date: Wed, 17 May 2023 15:16:04 +0000
Message-ID: <232250.rc1196689203@nixpkgs.nixlore.dev>
In-Reply-To: <232250.rc1195440967@nixpkgs.nixlore.dev>
References: <232250@nixpkgs.nixlore.dev> <232250.rc1195440967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232250#discussion_r1196689203
X-GitHub-Login: YBeaugnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -335,6 +397,24 @@ in
>            ln -s --force ${ovmfpackage}/FV/AAVMF_VARS.fd /run/${dirName}/nix-ovmf/
>            ln -s --force ${ovmfpackage}/FV/OVMF_VARS.fd /run/${dirName}/nix-ovmf/
>          '')}
> +
> +        # Symlink hooks to /var/lib

I pushed a commit with de-duplication, but i am not entirely convinced by my code.
