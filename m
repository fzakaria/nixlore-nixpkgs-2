From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytm: init at 1.2.0
Date: Mon, 25 Oct 2021 10:15:10 +0000
Message-ID: <142609.rc735456799@nixpkgs.nixlore.dev>
In-Reply-To: <142609.rc734926619@nixpkgs.nixlore.dev>
References: <142609@nixpkgs.nixlore.dev> <142609.rc734926619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142609#discussion_r735456799
X-GitHub-Login: wamserma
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

Upstream explicitly requests this version, so this is not a workaround for a bug in upstream.
