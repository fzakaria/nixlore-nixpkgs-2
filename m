From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openrgb: init
Date: Wed, 02 Jun 2021 22:21:29 +0000
Message-ID: <125413.rc644357919@nixpkgs.nixlore.dev>
In-Reply-To: <125413.patch.db9417554555@nixpkgs.nixlore.dev>
References: <125413@nixpkgs.nixlore.dev> <125413.patch.db9417554555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125413#discussion_r644357919
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/openrgb.nix b/nixos/modules/hardware/openrgb.nix
> @@ -0,0 +1,59 @@
> [...]
> +  cfg = config.programs.openrgb;
> +in
> +
> +{
> +  options.programs.openrgb = {
> +    enable = mkEnableOption ''
> +      OpenRGB support. Will install udev rules to allow for more devices
> +      to be shown, and optionally run OpenRGB as a server.

FYI `mkEnableOption` includes a trailing period so you can omit yours.
