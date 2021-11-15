From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctx: init at 0.pre+date=2021-10-09
Date: Mon, 15 Nov 2021 21:46:44 +0000
Message-ID: <141570.rc749705578@nixpkgs.nixlore.dev>
In-Reply-To: <141570.rc749267758@nixpkgs.nixlore.dev>
References: <141570@nixpkgs.nixlore.dev> <141570.rc749267758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141570#discussion_r749705578
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/ctx/default.nix b/pkgs/applications/terminal-emulators/ctx/default.nix
> @@ -0,0 +1,58 @@
> +{ lib
> +, stdenv
> +, fetchgit
> +, SDL2
> +, alsa-lib
> +, babl
> +, curl
> +, libdrm # Not documented

This dependency is required, but the documentation does not cite it.
