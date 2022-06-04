From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: add a few extra things by default
Date: Sat, 04 Jun 2022 17:55:18 +0000
Message-ID: <175738.rc889599548@nixpkgs.nixlore.dev>
In-Reply-To: <175738.rc889271042@nixpkgs.nixlore.dev>
References: <175738@nixpkgs.nixlore.dev> <175738.rc889271042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175738#discussion_r889599548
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

Do I do it in this PR or in another PR?
EDIT: I chose another PR, #178883.
