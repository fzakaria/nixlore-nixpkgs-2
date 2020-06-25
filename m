From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Thu, 25 Jun 2020 14:18:46 +0000
Message-ID: <91279.rc445594099@nixpkgs.nixlore.dev>
In-Reply-To: <91279.rc445441595@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev> <91279.rc445441595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#discussion_r445594099
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/haskell-language-server/default.nix b/pkgs/development/tools/haskell/haskell-language-server/default.nix
> @@ -0,0 +1,67 @@
> +{ mkDerivation, fetchgit

cabal2nix does miss the git dependency and the preCheck hook:

https://github.com/NixOS/nixpkgs/blob/72e5c024af9af386886d1a653189b9b0629254a5/pkgs/development/tools/haskell/haskell-language-server/default.nix#L57-L60
