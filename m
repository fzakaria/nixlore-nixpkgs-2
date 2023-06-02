From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [Backport release-23.05] Add packages
Date: Fri, 02 Jun 2023 20:21:02 +0000
Message-ID: <235645.rc1214800589@nixpkgs.nixlore.dev>
In-Reply-To: <235645.r1458432888@nixpkgs.nixlore.dev>
References: <235645@nixpkgs.nixlore.dev> <235645.r1458432888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235645#discussion_r1214800589
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/artwork/firewatch/default.nix b/pkgs/desktops/gnome/artwork/firewatch/default.nix
> @@ -0,0 +1,230 @@
> [...]
> +  pname = "wallpaper-firewatch";
> +<<<<<<< HEAD
> +  version = "2.1";
> +=======
> +  version = "0.1";
> +>>>>>>> a11990b425c31bde2882fa77d926db610b5b563f
> +  src = fetchzip {
> +    url = "https://cdn.manishk.dev/Firewatch.zip";

Is this URL guaranteed not to change? Otherwise, it makes a bad fixed-output derivation.
