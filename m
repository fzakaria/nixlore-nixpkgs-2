From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Fri, 23 Oct 2020 19:16:30 +0000
Message-ID: <93725.rc511096697@nixpkgs.nixlore.dev>
In-Reply-To: <93725.rc510557669@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.rc510557669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r511096697
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -25,17 +35,78 @@ in {
> [...]
> +      pulse = {
> +        enable = mkOption {
> +          default = false;
> +          type = types.bool;
> +          description = ''
> +            Enable transparent PulseAudio emulation using LD_LIBRARY_PATH.
> +          '';
> +        };

Done
