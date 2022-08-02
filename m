From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lightdm-slick-greeter: init at 1.5.9
Date: Tue, 02 Aug 2022 01:26:08 +0000
Message-ID: <184409.rc935034483@nixpkgs.nixlore.dev>
In-Reply-To: <184409.rc934917349@nixpkgs.nixlore.dev>
References: <184409@nixpkgs.nixlore.dev> <184409.rc934917349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184409#discussion_r935034483
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/slick.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/slick.nix
> @@ -0,0 +1,376 @@
> [...]
> +
> +    environment.systemPackages = [
> +      theme
> +      icons
> +      font
> +    ];
> +
> +    environment.etc."lightdm/slick-greeter.conf".text = ''

I think this is probably better, yeah, but I'm not quite sure which convention to follow, because I don't think the INI generator converts camel case to dashes?  I'll do some research and try to do this though.
