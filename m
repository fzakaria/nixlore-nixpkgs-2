From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Fri, 05 Feb 2021 18:48:57 +0000
Message-ID: <110615.rc571178087@nixpkgs.nixlore.dev>
In-Reply-To: <110615.patch.b9b9fff6d665@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.patch.b9b9fff6d665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r571178087
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -0,0 +1,265 @@
> [...]
> +              };
> +            };
> +            libpipewire-module-adapter = "null";
> +            libpipewire-module-link-factory = "null";
> +            libpipewire-module-session-manager = "null";
> +          };
> +
> +          objects = {

spa-node-factory is missing here, perhaps? The comments in `pipewire.conf.in` say this affects JACK clients.
