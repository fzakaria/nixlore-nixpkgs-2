From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openrgb: init
Date: Thu, 03 Jun 2021 04:45:25 +0000
Message-ID: <125413.rc644480265@nixpkgs.nixlore.dev>
In-Reply-To: <125413.rc644357919@nixpkgs.nixlore.dev>
References: <125413@nixpkgs.nixlore.dev> <125413.rc644357919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125413#discussion_r644480265
X-GitHub-Login: jonringer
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

Thanks
