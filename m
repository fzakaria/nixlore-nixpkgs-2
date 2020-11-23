From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-fzf: init at unstable-2020-11-12
Date: Mon, 23 Nov 2020 11:07:45 +0000
Message-ID: <95275.rc528624820@nixpkgs.nixlore.dev>
In-Reply-To: <95275.patch.b6340e5030cd@nixpkgs.nixlore.dev>
References: <95275@nixpkgs.nixlore.dev> <95275.patch.b6340e5030cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95275#discussion_r528624820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -377,6 +377,40 @@ in rec {
> [...]
> +        * Search commands and append to command prompt.
> +        * Search key bindings and execute.
> +        * User menu.
> +        * Popup window support.
> +      '';
> +      license = stdenv.lib.licenses.mit;
> +      platforms = stdenv.lib.platforms.unix;
> +      maintainers = with stdenv.lib.maintainers; [ kyleondy ];

You need to add yourself to the maintainers list.
