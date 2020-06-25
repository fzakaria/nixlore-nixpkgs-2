From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Thu, 25 Jun 2020 14:15:49 +0000
Message-ID: <91279.rc445591892@nixpkgs.nixlore.dev>
In-Reply-To: <91279.rc445441595@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev> <91279.rc445441595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#discussion_r445591892
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/haskell-language-server/default.nix b/pkgs/development/tools/haskell/haskell-language-server/default.nix
> @@ -0,0 +1,67 @@
> +{ mkDerivation, fetchgit

As long as you're using cabal2nix and the Haskell architecture in nixpkgs, it should be easy to automate the creation and updates of these two derivations.

There is often no reason to edit derivations from `cabal2nix` by hand (except as overrides in configuration-common.nix).
