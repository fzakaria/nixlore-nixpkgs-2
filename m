From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lightdm-slick-greeter: init at 1.5.9
Date: Mon, 01 Aug 2022 21:02:11 +0000
Message-ID: <184409.rc934917349@nixpkgs.nixlore.dev>
In-Reply-To: <184409.patch.fdac82a30720@nixpkgs.nixlore.dev>
References: <184409@nixpkgs.nixlore.dev> <184409.patch.fdac82a30720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184409#discussion_r934917349
X-GitHub-Login: IvarWithoutBones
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

Could an INI generator be used instead with a `settings` option? Manually including anything configurable seems like a lot of effort to maintain.
