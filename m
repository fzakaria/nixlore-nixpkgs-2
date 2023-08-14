From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 16:25:52 +0000
Message-ID: <245243.rc1293702157@nixpkgs.nixlore.dev>
In-Reply-To: <245243.rc1293272215@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.rc1293272215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1293702157
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -1,77 +1,193 @@
> [...]
> +nix-shell -p nixpkgs-review --run "nixpkgs-review pr 12345"
> +```
> -In addition to writing properly formatted commit messages, it's important to include relevant information so other developers can later understand *why* a change was made. While this information usually can be found by digging code, mailing list/Discourse archives, pull request discussions or upstream changes, it may require a lot of work.
> +Alternatively, with flakes (and analogously for the other commands below):
> 
> -Package version upgrades usually allow for simpler commit messages, including attribute name, old and new version, as well as a reference to the relevant release notes/changelog. Every once in a while a package upgrade requires more extensive changes, and that subsequently warrants a more verbose message.
> +```ShellSession
> +nix run nixpkgs#nixpkgs-review -- pr 12345

This was already included in https://nixos.org/manual/nixpkgs/stable/#submitting-changes-tested-compilation, I don't think it should be discussed here
