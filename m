From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Thu, 25 Jun 2020 09:51:23 +0000
Message-ID: <91279.rc445441595@nixpkgs.nixlore.dev>
In-Reply-To: <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev> <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#discussion_r445441595
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/haskell-language-server/default.nix b/pkgs/development/tools/haskell/haskell-language-server/default.nix
> @@ -0,0 +1,67 @@
> +{ mkDerivation, fetchgit

Would you be able to create an update script for this file, and `pkgs/development/tools/haskell/haskell-language-server/hls-ghcide.nix`?

I'm imagining something similar to https://github.com/NixOS/nixpkgs/blob/ec1d9c63d7487685f64a8b7fe2ea018669267b12/pkgs/development/tools/purescript/spago/update.sh.

If this is too much work, could you add a README.md with an explanation of how to update these `pkgs/development/tools/haskell/haskell-language-server/default.nix` and `pkgs/development/tools/haskell/haskell-language-server/hls-ghcide.nix` files when a new version of the libraries come out?
