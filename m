From: "jakefwoods" <jakefwoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/undervolt: misc cleanups / fixes
Date: Fri, 12 Jun 2020 01:31:37 +0000
Message-ID: <90144.rc439160540@nixpkgs.nixlore.dev>
In-Reply-To: <90144.patch.afae933693b8@nixpkgs.nixlore.dev>
References: <90144@nixpkgs.nixlore.dev> <90144.patch.afae933693b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90144#discussion_r439160540
X-GitHub-Login: jakefwoods
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -1,18 +1,32 @@
> [...]
> +    cache = cfg.coreOffset;
> +    gpu = cfg.gpuOffset;
> +    uncore = cfg.uncoreOffset;
> +    analogio = cfg.analogioOffset;
> +
> +    temp-bat = cfg.tempBat;
> +    temp-ac = cfg.tempAc;
> +  };

This is really nice :+1:
