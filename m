From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: failure on extensions-0.0.0.1 while bumping from ghc8107 to ghc902
Date: Sun, 11 Sep 2022 18:39:17 +0000
Message-ID: <190654.c1243019599@nixpkgs.nixlore.dev>
In-Reply-To: <190654@nixpkgs.nixlore.dev>
References: <190654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190654#issuecomment-1243019599
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream doesn't support GHC 9.0 yet: https://github.com/kowainik/extensions/issues/73

If only trivial changes are required to accomodate a new compiler version we usually consider carrying a downstream fix, if one is PR-ed.
