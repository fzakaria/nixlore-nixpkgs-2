From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway-unwrapped: rename wlroots_0_16 argument to wlroots
Date: Mon, 26 Jun 2023 19:18:13 +0000
Message-ID: <237044.rc1242653675@nixpkgs.nixlore.dev>
In-Reply-To: <237044.rc1227319801@nixpkgs.nixlore.dev>
References: <237044@nixpkgs.nixlore.dev> <237044.rc1227319801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237044#discussion_r1242653675
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -16,7 +16,7 @@ assert extraSessionCommands != "" -> withBaseWrapper;
>  with lib;
>  
>  let
> -  sway = sway-unwrapped.override { inherit isNixOS enableXWayland; };
> +  sway = sway-unwrapped.overrideAttrs (oa: { inherit isNixOS enableXWayland; });

Ok, it would be great if we could get input from someone who's really familiar with the technical differences but it should be fine/acceptable either way so I'm fine with merging it as it is.
