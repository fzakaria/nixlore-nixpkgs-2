From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Fri, 17 Sep 2021 15:56:18 +0000
Message-ID: <130441.c921905767@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-921905767
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just came across this while trying to upgrade nixpkgs in one of my projects. There `nixpkgs.pkgsMusl.haskell.packages.integer-simple.ghc8104` used to work in the past just fine, and we used it  Was that just by accident?

I’ll try to build it with `pkgsStatic`. I admit that I didn’t understand the difference so far.
