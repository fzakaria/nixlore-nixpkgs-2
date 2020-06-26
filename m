From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Fri, 26 Jun 2020 07:36:43 +0000
Message-ID: <91279.rc446018394@nixpkgs.nixlore.dev>
In-Reply-To: <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev> <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#discussion_r446018394
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/haskell-language-server/hls-ghcide.nix b/pkgs/development/tools/haskell/haskell-language-server/hls-ghcide.nix
> @@ -0,0 +1,68 @@
> +# A forked version of ghcide by the haskell-language-server team
> +#
> +# This file was generated using cabal2nix and required manual edition,
> +# there is no automated way to upgrade it.
> +# 1. upgrade the git revision
> +# 2. trial and error to make it work

Like I said above, the automated way to upgrade this should be to just re-run `cabal2nix`.

Any sort of trail and error to make it work (like adding the git dependency, etc) should be added in the `configuration-common.nix` file, not manually in these two files.
