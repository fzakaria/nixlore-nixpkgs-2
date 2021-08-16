From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.21.2 -> 0.23.1
Date: Mon, 16 Aug 2021 20:30:20 +0000
Message-ID: <131559.rc689838338@nixpkgs.nixlore.dev>
In-Reply-To: <131559.patch.b4038eacd8bc@nixpkgs.nixlore.dev>
References: <131559@nixpkgs.nixlore.dev> <131559.patch.b4038eacd8bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131559#discussion_r689838338
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -52,7 +52,12 @@ buildPythonApplication rec {
> [...]
> -    pkg-config sphinx ncurses
> +    pkg-config ncurses
> +    sphinx
> +    furo
> +    sphinx-copybutton
> +    sphinxext-opengraph
> +    sphinx-inline-tabs
>      installShellFiles

I'd suggest one package per line only and sorting
