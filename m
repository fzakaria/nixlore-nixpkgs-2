From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openrgb: init
Date: Wed, 02 Jun 2021 22:11:24 +0000
Message-ID: <125413.rc644353446@nixpkgs.nixlore.dev>
In-Reply-To: <125413.patch.db9417554555@nixpkgs.nixlore.dev>
References: <125413@nixpkgs.nixlore.dev> <125413.patch.db9417554555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125413#discussion_r644353446
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/openrgb.nix b/nixos/modules/hardware/openrgb.nix
> @@ -0,0 +1,59 @@
> [...]
> +      OpenRGB support. Will install udev rules to allow for more devices
> +      to be shown, and optionally run OpenRGB as a server.
> +    '';
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.openrgb;
> +      description = "The port the OpenRGB server will listen.";

I believe this is a mistake?
