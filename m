From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytm: init at 1.2.0
Date: Sat, 23 Oct 2021 05:10:36 +0000
Message-ID: <142609.rc734926619@nixpkgs.nixlore.dev>
In-Reply-To: <142609.patch.9d03ddeca9a4@nixpkgs.nixlore.dev>
References: <142609@nixpkgs.nixlore.dev> <142609.patch.9d03ddeca9a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142609#discussion_r734926619
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytm/default.nix b/pkgs/development/python-modules/pytm/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, pydal
> +, graphviz
> +, pandoc
> +, plantuml
> +}:
> +
> +let
> +  pydal-pinned = pydal.overrideAttrs (old: {

I don't think this package is used anywhere else, how about just bumping it globally?
