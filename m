From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: hooks support
Date: Wed, 17 May 2023 09:29:36 +0000
Message-ID: <232250.rc1196213748@nixpkgs.nixlore.dev>
In-Reply-To: <232250.rc1195440967@nixpkgs.nixlore.dev>
References: <232250@nixpkgs.nixlore.dev> <232250.rc1195440967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232250#discussion_r1196213748
X-GitHub-Login: bjornfor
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

+1 for abstracting the WETness away. (Map over cfg.hooks attrNames?)
