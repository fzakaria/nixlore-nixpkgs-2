From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: support Apple Silicon on head/9.2.1
Date: Mon, 08 Nov 2021 22:42:52 +0000
Message-ID: <136049.c963641393@nixpkgs.nixlore.dev>
In-Reply-To: <136049@nixpkgs.nixlore.dev>
References: <136049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136049#issuecomment-963641393
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, the situation with `pkgs/development/compilers/ghc/*.nix` is a little bit messy, because there is lots of copy-pasta going on and it would be very nice if things were abstracted into one common.nix file, but I guess noone has time to do this properly.

See #123599. Big problem is that some stuff is (quite) different, e. g. integer-simple vs. ghc-bignum. Overall it's probably a matter of lacking time and motivation.
