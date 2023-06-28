From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepfilter-ladspa,nixos/deepfilter,nixos/rnnoise: init
Date: Wed, 28 Jun 2023 21:58:01 +0000
Message-ID: <240048.rc1245810053@nixpkgs.nixlore.dev>
In-Reply-To: <240048.rc1243788260@nixpkgs.nixlore.dev>
References: <240048@nixpkgs.nixlore.dev> <240048.rc1243788260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240048#discussion_r1245810053
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/filter.nix b/nixos/modules/services/desktops/pipewire/filter.nix
> @@ -0,0 +1,165 @@
> [...]
> +          control = {
> +            "Attenuation Limit (dB)" = pwcfg.deepfilter.attenuationLimit;
> +          };
> +        } ];
> +        "audio.rate" = 48000;
> +        "audio.position" = ["FL"];
> +        "capture.props" = {
> +          "node.passive" = true;

On my system at least, it auto-connects to the only audio source I have. I haven't been able to test it with multiple sources though.
