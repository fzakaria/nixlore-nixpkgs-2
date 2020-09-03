From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Thu, 03 Sep 2020 13:48:42 +0000
Message-ID: <96697.rc482991682@nixpkgs.nixlore.dev>
In-Reply-To: <96697.patch.52f028f2d9f3@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev> <96697.patch.52f028f2d9f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#discussion_r482991682
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -104,6 +103,15 @@ in {
>          Extra packages to be installed system wide.
>        '';
>      };
> +

This options is pretty redundant/confusing. If you are trying to make a default option configurable you can simply set the value using `mkDefault`, see `programs.dconf.enable = mkDefault true;` just below.
