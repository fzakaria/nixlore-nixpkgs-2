From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: cabal unable to find alex and happy in a shell produced with `shellFor`
Date: Tue, 20 Jul 2021 14:39:58 +0000
Message-ID: <130556.c883448337@nixpkgs.nixlore.dev>
In-Reply-To: <130556@nixpkgs.nixlore.dev>
References: <130556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130556#issuecomment-883448337
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think v2 is just stricter in a lot of places. Cabal wants the executable in the package database, but right now it doesn't get there.
