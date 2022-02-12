From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmdoc: init at 0.9.1
Date: Sat, 12 Feb 2022 20:24:51 +0000
Message-ID: <159599.rc805200929@nixpkgs.nixlore.dev>
In-Reply-To: <159599.patch.ddf002c0ac03@nixpkgs.nixlore.dev>
References: <159599@nixpkgs.nixlore.dev> <159599.patch.ddf002c0ac03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159599#discussion_r805200929
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mmdoc/default.nix b/pkgs/tools/text/mmdoc/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, meson
> +, pkg-config
> +}:
> +
> +let
> +
> +cmark-gfm' = cmark-gfm.overrideAttrs (oldAttrs: rec {
> +  # remove when https://github.com/github/cmark-gfm/pull/248 merged and released

Why not apply this in the main `cmark-gfm` package?
