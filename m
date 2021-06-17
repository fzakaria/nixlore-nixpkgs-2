From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix is broken on nixos-20.09
Date: Thu, 17 Jun 2021 07:38:28 +0000
Message-ID: <108246.c863007122@nixpkgs.nixlore.dev>
In-Reply-To: <108246@nixpkgs.nixlore.dev>
References: <108246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108246#issuecomment-863007122
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this should be precisely the issue that the new error message benefits from. However, I can't reproduce the original issue with current `haskell-updates` which isn't using the unstable version of cabal2nix (that has the fix) yet. Seems like something else changed that resolved the issue.

Edit: I can't even reproduce the original expression which is very strange.
