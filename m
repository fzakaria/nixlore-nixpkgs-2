From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pipewire 0.3.31
Date: Sat, 03 Jul 2021 21:30:01 +0000
Message-ID: <128540.rc663411109@nixpkgs.nixlore.dev>
In-Reply-To: <128540.patch.ef532a044360@nixpkgs.nixlore.dev>
References: <128540@nixpkgs.nixlore.dev> <128540.patch.ef532a044360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128540#discussion_r663411109
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix b/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix
> @@ -78,6 +80,15 @@ in {
> [...]
> +          type = json.type;
> +          description = ''
> +            Configuration for the bluez5 hardware database. For details see
> +            https://gitlab.freedesktop.org/pipewire/pipewire/-/blob/${cfg.package.version}/src/daemon/media-session.d/bluez-hardware.conf
> +          '';
> +          default = {};
> +        };
> +

Like I mentioned in my comment, please remove this option but keep the file in /etc. Other than that everything looks good & works on my machine as it should.
