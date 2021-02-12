From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Fri, 12 Feb 2021 20:03:38 +0000
Message-ID: <110615.rc575490120@nixpkgs.nixlore.dev>
In-Reply-To: <110615.rc563183420@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.rc563183420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r575490120
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -46,12 +66,127 @@ in {
> [...]
> +                nice.level = -11;
> +                rt.prio = 20;
> +                rt.time.soft = 200000;
> +                rt.time.hard = 200000;
> +              };
> +              flags = "ifexists|nofail";
> +            };
> +            libpipewire-module-protocol-native = null;

Is this addressed now? Do we care?
