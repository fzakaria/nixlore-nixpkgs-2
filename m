From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Fri, 26 Jun 2020 11:25:43 +0000
Message-ID: <91279.c650129143@nixpkgs.nixlore.dev>
In-Reply-To: <91279@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#issuecomment-650129143
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * [ ]  regenerating `pkgs/development/haskell-modules/hackage-packages.nix` with the matching all-cabal-hashes version

Let me know if you have problems with that. We introduced `./regenerate-nixpkgs.sh` to `cabal2nix` that should help a lot with this job and I would be really interested if it is helpful for other people.
