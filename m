From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Tue, 18 Oct 2022 18:08:19 +0000
Message-ID: <196624.rc998560825@nixpkgs.nixlore.dev>
In-Reply-To: <196624.patch.fcbbc69f132e@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev> <196624.patch.fcbbc69f132e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#discussion_r998560825
X-GitHub-Login: Scrumplex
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

```suggestion
  Users with existing installations should rename `~/.local/share/multimc` to
  `~/.local/share/PrismLauncher`. The main config file's path has also moved from
  `~/.local/share/multimc/multimc.cfg` to
  `~/.local/share/PrismLauncher/prismlauncher.cfg`.
```
