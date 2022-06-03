From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: add a few extra things by default
Date: Fri, 03 Jun 2022 19:21:19 +0000
Message-ID: <175738.rc889271042@nixpkgs.nixlore.dev>
In-Reply-To: <175738.patch.5e84f7899e53@nixpkgs.nixlore.dev>
References: <175738@nixpkgs.nixlore.dev> <175738.patch.5e84f7899e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175738#discussion_r889271042
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -476,6 +477,12 @@ in
> [...]
>            gwenview
>            okular
> +
> +          # For kinfocenter
> +          pkgs.glxinfo
> +          pkgs.pciutils
> +          pkgs.vulkan-tools
> +          pkgs.xorg.xdpyinfo

Now that I think about it, I could instead wrap the executable of pkgs/desktops/plasma-5/kinfocenter.nix to include these in PATH...
Would it be better?
