From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sun, 06 Sep 2020 15:58:00 +0000
Message-ID: <97256.rc484086253@nixpkgs.nixlore.dev>
In-Reply-To: <97256.rc483995620@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.rc483995620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484086253
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -0,0 +1,148 @@
> [...]
> +      # cinnamon-killer-daemon: provided by cinnamon-common
> +
> +      # packages
> +      nemo
> +      cinnamon-control-center
> +      cinnamon-settings-daemon
> +      gnome3.libgnomekbd
> +      # TODO: these are optional, but part of "the cinnamon experience" - add via option like gnome? (also not packaged yet)

There's a lot more apps they made and other ones that are "shipped by default", I've' made it an option
