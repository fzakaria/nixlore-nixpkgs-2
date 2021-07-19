From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: cabal unable to find alex and happy in a shell produced with `shellFor`
Date: Mon, 19 Jul 2021 15:59:37 +0000
Message-ID: <130556.c882665283@nixpkgs.nixlore.dev>
In-Reply-To: <130556@nixpkgs.nixlore.dev>
References: <130556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130556#issuecomment-882665283
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is from switching to new-style cabal builds. A temporary workaround is to always use `cabal v1-` in commands.
