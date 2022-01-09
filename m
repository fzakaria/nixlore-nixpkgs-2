From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Start decoupling X and graphics support with `videoDrivers`
Date: Sun, 09 Jan 2022 04:13:19 +0000
Message-ID: <153808.rc780732651@nixpkgs.nixlore.dev>
In-Reply-To: <153808.patch.60820edab26a@nixpkgs.nixlore.dev>
References: <153808@nixpkgs.nixlore.dev> <153808.patch.60820edab26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153808#discussion_r780732651
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/graphics.nix b/nixos/modules/hardware/graphics.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +
> +  };

Note nothing happens yet, because the boot modules are appended per-card.
