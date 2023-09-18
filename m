From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp: add Darwin support
Date: Mon, 18 Sep 2023 12:48:38 +0000
Message-ID: <255856.rc1328672818@nixpkgs.nixlore.dev>
In-Reply-To: <255856.rc1328621633@nixpkgs.nixlore.dev>
References: <255856@nixpkgs.nixlore.dev> <255856.rc1328621633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255856#discussion_r1328672818
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/warp/default.nix b/pkgs/applications/networking/warp/default.nix
> @@ -15,6 +15,8 @@
>  , glib
>  , gtk4
>  , libadwaita
> +, Security
> +, Foundation

Depending on the singular deps rather than the package set done everywhere else in Nixpkgs and closer to what we do for regular `pkgs` deps, so I won't stray away from that.

Once we (as a broader community, not necessarily through an RFC) decide which way to go, we can migrate all of these in one go should we need to. I have no particularly strong preference either way.
