From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] moonraker: init at unstable-2021-07-18, nixos/moonraker: init
Date: Wed, 21 Jul 2021 01:49:00 +0000
Message-ID: <130617.rc673602557@nixpkgs.nixlore.dev>
In-Reply-To: <130617.rc672737293@nixpkgs.nixlore.dev>
References: <130617@nixpkgs.nixlore.dev> <130617.rc672737293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130617#discussion_r673602557
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/moonraker.nix b/nixos/modules/services/misc/moonraker.nix
> @@ -0,0 +1,141 @@
> [...]
> +        description = "The Moonraker package.";
> +      };
> +
> +      klipperSocket = mkOption {
> +        type = types.path;
> +        example = "/run/klipper/api";
> +        description = "Path to Klipper's API socket.";
> +      };

Ok, will add a default to `services.klipper` as well.
