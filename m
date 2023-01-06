From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcjs has broken
Date: Fri, 06 Jan 2023 14:04:09 +0000
Message-ID: <208812.c1373687246@nixpkgs.nixlore.dev>
In-Reply-To: <208812@nixpkgs.nixlore.dev>
References: <208812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208812#issuecomment-1373687246
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gabriella439 `nix-build -E 'with import ./. {}; srcOnly (haskell.compiler.ghcjs.overrideAttrs { dontInstall = false; })'` should do the trick.
