From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Sat, 06 Feb 2021 10:11:21 +0000
Message-ID: <110615.rc571401793@nixpkgs.nixlore.dev>
In-Reply-To: <110615.patch.3d6968828932@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.patch.3d6968828932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r571401793
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix b/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix
> @@ -0,0 +1,336 @@
> [...]
> +            #
> +            # Supported headset roles: hsp_hs (HSP Headset),
> +            #                          hsp_ag (HSP Audio Gateway),
> +            #                          hfp_ag (HFP Audio Gateway)
> +            #bluez5.headset-roles = [ hsp_hs hsp_ag hfp_ag ]
> +
> +            # Enabled A2DP codecs (default: all)
> +            #bluez5.codecs = [ sbc aac ldac aptx aptx_hd ]

Should the commented out code not be at least valid nix code?
