From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellSrc2Nix: Use wrapped cabal2nix
Date: Sun, 03 Jan 2021 03:23:22 +0000
Message-ID: <108248.c753562001@nixpkgs.nixlore.dev>
In-Reply-To: <108248@nixpkgs.nixlore.dev>
References: <108248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108248#issuecomment-753562001
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mentioned in https://github.com/NixOS/nixpkgs/issues/108246#issuecomment-753561883, but I don't _think_ this is the correct solution.  We explicitly switched to using `cabal2nix-unwrapped` in https://github.com/NixOS/nixpkgs/pull/81125.

However, I don't know why @bgamari would be seeing this error.
