From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayqt, qtgreet: init
Date: Sat, 22 Oct 2022 12:58:00 +0000
Message-ID: <195371.rc1002464654@nixpkgs.nixlore.dev>
In-Reply-To: <195371.rc1002210436@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev> <195371.rc1002210436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371#discussion_r1002464654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/greetd/qtgreet/default.nix b/pkgs/applications/display-managers/greetd/qtgreet/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  qtbase,
> +  json_c,
> +  wlroots,
> +  wayqt,
> +  wayland,
> +  pixman
> +}:

That is not how it works or could work. If we don't do anything until it is fully automated then we don't get anywhere.

Alejandra purposely decided to do all formatting differently than nixpkgs, nix-fmt or nixpkgs-fmt and we can't use two formatters that are complete opposites.
