From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] katawa-shoujo: init at 1.3.1
Date: Sun, 05 Mar 2023 17:42:14 +0000
Message-ID: <214941.rc1125706314@nixpkgs.nixlore.dev>
In-Reply-To: <214941.rc1125700669@nixpkgs.nixlore.dev>
References: <214941@nixpkgs.nixlore.dev> <214941.rc1125700669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214941#discussion_r1125706314
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katawa-shoujo/default.nix b/pkgs/games/katawa-shoujo/default.nix
> @@ -0,0 +1,179 @@
> [...]
> +, libpng12
> +, libX11
> +, libXext
> +, libXi
> +, libXmu
> +, runtimeShell
> +, SDL
> +, withSDL2 ? true

`SDL_compat` gave me problems with some wrapping outside of Nixpkgs, but I've worked around since. Could still be nice to replace the vendored SDL1 libraries with Nixpkgs-built (and possibly more updated) ones but w/e. Non-`SDL_compat` support dropped.
