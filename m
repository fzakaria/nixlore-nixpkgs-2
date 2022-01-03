From: "ehamberg" <ehamberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Beam/Elixir: Add section on using an overlay
Date: Mon, 03 Jan 2022 21:17:22 +0000
Message-ID: <153348.rc777708407@nixpkgs.nixlore.dev>
In-Reply-To: <153348.rc777618922@nixpkgs.nixlore.dev>
References: <153348@nixpkgs.nixlore.dev> <153348.rc777618922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153348#discussion_r777708407
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -280,6 +280,39 @@ mkShell {
> [...]
> +
> +… and then use this overlay in your development environment:
> +
> +#### `shell.nix`
> +
> +```nix
> +let
> +  elixir_1_13_1_overlay = import ./nix/elixir-1.13.1.nix;

No, that's a good suggestion. Will update the PR. 👍🏻
