From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Sun, 11 Apr 2021 09:24:54 +0000
Message-ID: <119049.rc611158543@nixpkgs.nixlore.dev>
In-Reply-To: <119049.rc611123810@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev> <119049.rc611123810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#discussion_r611158543
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -106,4 +115,204 @@ rec {
> [...]
> +            Note: lowercase atoms still need to be prefixed by ':'
> +          */
> +          mkAtom = value: {
> +            inherit value;
> +            _elixirType = "atom";
> +          };
> +
> +          /* Make an Elixir atom.

bad copy-pasta...
