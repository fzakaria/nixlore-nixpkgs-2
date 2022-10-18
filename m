From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Tue, 18 Oct 2022 18:51:08 +0000
Message-ID: <196624.rc998597106@nixpkgs.nixlore.dev>
In-Reply-To: <196624.rc998560825@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev> <196624.rc998560825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#discussion_r998597106
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -581,7 +581,21 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
> +  developers being hostile to 3rd party package maintainers. PrismLauncher
> +  removes all MultiMC branding and is aimed at providing proper 3rd party
> +  packages like the one contained in Nixpkgs. This change affects the data
> +  folder where game instances and other save and configuration files are stored.
> +  Users with existing installations should rename `~/.local/share/multimc` to
> +  `~/.local/share/PolyMC`. The main config file's path has also moved from
> +  `~/.local/share/multimc/multimc.cfg` to
> +  `~/.local/share/PolyMC/prismlauncher.cfg`.

> The launcher looks for the old directories first. This is our current way of "migrating" users. In the future `.local/share/PrismLauncher` should be preferred data directory.

Gotcha, in that case I've updated the release notes to reflect this
