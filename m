From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-fzf: init at unstable-2020-11-12
Date: Mon, 23 Nov 2020 14:44:37 +0000
Message-ID: <95275.rc528753080@nixpkgs.nixlore.dev>
In-Reply-To: <95275.rc528624820@nixpkgs.nixlore.dev>
References: <95275@nixpkgs.nixlore.dev> <95275.rc528624820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95275#discussion_r528753080
X-GitHub-Login: timstott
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

Which you can find [here](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) and should be updated in its own commit with the message `maintainers: add kyleondy`.

You can find your `githubId` with `curl -s https://api.github.com/users/kyleondy | jq '.id'`
