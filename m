From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Fri, 26 Jun 2020 08:52:42 +0000
Message-ID: <91279.c650067859@nixpkgs.nixlore.dev>
In-Reply-To: <91279@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#issuecomment-650067859
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO
- [x] use a update.sh script to generate `pkgs/development/tools/haskell/haskell-language-server/default.nix` and `pkgs/development/tools/haskell/haskell-language-server/hls-ghcide.nix`
- [x] make override in `pkgs/development/haskell-modules/configuration-common.nix`
- [x] regenerating `pkgs/development/haskell-modules/hackage-packages.nix` with the matching all-cabal-hashes version
