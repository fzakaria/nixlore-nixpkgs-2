From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Tue, 09 Feb 2021 09:12:17 +0000
Message-ID: <110615.rc572711795@nixpkgs.nixlore.dev>
In-Reply-To: <110615.patch.3d6968828932@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.patch.3d6968828932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r572711795
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix b/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix
> @@ -0,0 +1,336 @@
> [...]
> +                api.alsa.use-acp = true;
> +                #api.alsa.use-ucm = true
> +                #api.alsa.soft-mixer = false
> +                #api.alsa.ignore-dB = false
> +                #device.profile-set = "profileset-name"
> +                #device.profile = "default profile name"
> +                api.acp.auto-profile = false;
> +                api.acp.auto-port = false;

How would I override these values from a nixos module? Also is `auto-port` and `auto-profile` the options I need to set to make pipewire switch to headphone once it is plugged in?
