From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Fri, 05 Feb 2021 20:01:04 +0000
Message-ID: <110615.rc571217831@nixpkgs.nixlore.dev>
In-Reply-To: <110615.rc571178087@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.rc571178087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r571217831
X-GitHub-Login: eadwu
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

The format allows for duplicate keys, which is hard to represent through Nix's structured attributes (without messing implementing it in a non-nix friendly way).
