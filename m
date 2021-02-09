From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Tue, 09 Feb 2021 10:44:19 +0000
Message-ID: <110615.rc572777449@nixpkgs.nixlore.dev>
In-Reply-To: <110615.rc572711795@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.rc572711795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r572777449
X-GitHub-Login: jansol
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

See updated OP in #102547 .

I'm not familiar with any of the options besides the two shown in the example.
