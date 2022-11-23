From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Asphyxia core: init at 1.40d
Date: Wed, 23 Nov 2022 02:31:06 +0000
Message-ID: <201579.rc1029974586@nixpkgs.nixlore.dev>
In-Reply-To: <201579.rc1026988281@nixpkgs.nixlore.dev>
References: <201579@nixpkgs.nixlore.dev> <201579.rc1026988281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201579#discussion_r1029974586
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asphyxia-core.nix b/nixos/modules/services/games/asphyxia-core.nix
> @@ -0,0 +1,158 @@
> [...]
> +        type = types.port;
> +        default = 8083;
> +        description = lib.mdDoc ''
> +          Specifies the port to listen on.
> +        '';
> +      };
> +
> +      matchingPort = mkOption {

it's for matchmaking - "matching" is the language used by the asphyxia devs
