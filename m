From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.15 -> 0.3.16
Date: Sun, 22 Nov 2020 10:57:33 +0000
Message-ID: <104553.rc528317803@nixpkgs.nixlore.dev>
In-Reply-To: <104553.rc528314549@nixpkgs.nixlore.dev>
References: <104553@nixpkgs.nixlore.dev> <104553.rc528314549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104553#discussion_r528317803
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -49,8 +45,13 @@ in {
>          enable = mkEnableOption "JACK audio emulation";
>        };
>  
> -      pulse = {
> -        enable = mkEnableOption "PulseAudio emulation";
> +      pulse-server = {
> +        enable = mkEnableOption "Act as a PulseAudio server";

"PulseAudio server emulation" maybe?
