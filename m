From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sat, 18 Sep 2021 10:18:50 +0000
Message-ID: <130441.c922254378@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922254378
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, using `pkgStatic` didn’t help in my case, as some libraries using TH now did not build. And I guess that makes sense, with `pkgsMusl` the dependencies were all available for both static and dynamic linking. I’ll try using `static-haskell-nix` again, although I was quite happy when it worked with just nixpkgs before.
