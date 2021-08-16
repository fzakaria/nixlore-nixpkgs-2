From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.21.2 -> 0.23.1
Date: Mon, 16 Aug 2021 20:36:58 +0000
Message-ID: <131559.rc689842489@nixpkgs.nixlore.dev>
In-Reply-To: <131559.rc689838338@nixpkgs.nixlore.dev>
References: <131559@nixpkgs.nixlore.dev> <131559.rc689838338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131559#discussion_r689842489
X-GitHub-Login: Luflosi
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

I have now sorted `nativeBuildInputs` somewhat but not the last five packages because I like to keep them in the original order provided by upstream: https://github.com/kovidgoyal/kitty/blob/f67995d5d35acd5db4a9086997a93b82f21b2c6a/docs/requirements.txt
