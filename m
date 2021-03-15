From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Chromium BSU game
Date: Mon, 15 Mar 2021 20:42:47 +0000
Message-ID: <116460.rc594669297@nixpkgs.nixlore.dev>
In-Reply-To: <116460.patch.5069b4da474d@nixpkgs.nixlore.dev>
References: <116460@nixpkgs.nixlore.dev> <116460.patch.5069b4da474d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116460#discussion_r594669297
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/chromium-bsu/default.nix b/pkgs/games/chromium-bsu/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +, freealut
> +, freeglut
> +, ftgl
> +, gettext
> +, libGL
> +, libGLU
> +, openal
> +, pkg-config

This list should be sorted. It is ok if `lib` stays at the top, or if you divide this into groups (e.g. `lib,stdenv,fetchurl`, rest, or such) and the sort each group it alphabetically, but it should be sorted, especially, because it currently looks pretty random.
