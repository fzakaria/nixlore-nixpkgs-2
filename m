From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: improve assertion messages
Date: Wed, 06 Jan 2021 08:09:19 +0000
Message-ID: <108541.rc552425770@nixpkgs.nixlore.dev>
In-Reply-To: <108541.patch.ddf11daac70f@nixpkgs.nixlore.dev>
References: <108541@nixpkgs.nixlore.dev> <108541.patch.ddf11daac70f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108541#discussion_r552425770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -93,11 +93,11 @@ in {
>      assertions = [
>        {
>          assertion = cfg.pulse.enable -> !config.hardware.pulseaudio.enable;
> -        message = "PipeWire based PulseAudio server emulation replaces PulseAudio";
> +        message = "PipeWire based PulseAudio server emulation replaces PulseAudio. Disable `hardware.pulseaudio.enable`";

Do I need to disable something or is something for me disabled?
