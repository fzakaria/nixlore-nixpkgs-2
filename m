From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Wed, 27 Sep 2023 01:06:12 +0000
Message-ID: <247256.rc1337921373@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1337876755@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1337876755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1337921373
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -4,6 +4,37 @@ with lib;
> [...]
> +    "km-00000816.ini"
> +    "km-0000100c.ini"
> +    "km-00010409.ini"
> +    "km-19360409.ini"
> +    "sesman.ini"
> +    "startwm.sh"
> +    "xrdp.ini"
> +    "xrdp_keyboard.ini"

That derivation where the xrdp dotfiles come from. If I expose it as a folder it can't save the certificates because the resulting path will be inside the Nix store
