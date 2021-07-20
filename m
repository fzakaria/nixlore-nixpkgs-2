From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] moonraker: init at unstable-2021-07-18, nixos/moonraker: init
Date: Tue, 20 Jul 2021 01:13:47 +0000
Message-ID: <130617.rc672737293@nixpkgs.nixlore.dev>
In-Reply-To: <130617.patch.5fbdf2ef1f06@nixpkgs.nixlore.dev>
References: <130617@nixpkgs.nixlore.dev> <130617.patch.5fbdf2ef1f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130617#discussion_r672737293
X-GitHub-Login: lovesegfault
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

Set a default
