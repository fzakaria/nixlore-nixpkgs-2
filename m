From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: hooks support
Date: Tue, 16 May 2023 16:48:34 +0000
Message-ID: <232250.rc1195440967@nixpkgs.nixlore.dev>
In-Reply-To: <232250.patch.9617d41ab1c7@nixpkgs.nixlore.dev>
References: <232250@nixpkgs.nixlore.dev> <232250.patch.9617d41ab1c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232250#discussion_r1195440967
X-GitHub-Login: jian-lin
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

It seems we can reduce duplication with some abstraction (function).

Not a strong opinion though.
