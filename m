From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellSrc2Nix: Use wrapped cabal2nix
Date: Sun, 03 Jan 2021 09:26:03 +0000
Message-ID: <108248.c753590000@nixpkgs.nixlore.dev>
In-Reply-To: <108248@nixpkgs.nixlore.dev>
References: <108248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108248#issuecomment-753590000
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @cdepillabout that it's surprising that cabal2nix calls nix-prefetch-url, and that this solution is not great, since we loose all the benefits of `cabal2nix-unwrapped`.

I'm wondering what the nix-prefetch-url call is exactly, if it is legitimate, and if so, if it is possible to make another wrapper that has just nix-prefetch-url without the many other prefetch scripts.
