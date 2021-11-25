From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "Lightweight Music Server" application + service
Date: Thu, 25 Nov 2021 17:21:15 +0000
Message-ID: <147206.rc757054917@nixpkgs.nixlore.dev>
In-Reply-To: <147206.rc756076883@nixpkgs.nixlore.dev>
References: <147206@nixpkgs.nixlore.dev> <147206.rc756076883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147206#discussion_r757054917
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/lms.nix b/nixos/modules/services/misc/lms.nix
> @@ -0,0 +1,234 @@
> [...]
> +
> +    coverArtJpegQuality = mkOption {
> +      type = types.int;
> +      default = 75;
> +      description = ''
> +        JPEG quality for covers (range is 1-100).
> +      '';
> +    };

Yes! Very much so. :+1:
