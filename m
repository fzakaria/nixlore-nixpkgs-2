From: "SirensOfTitan" <SirensOfTitan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Thu, 27 Jan 2022 17:55:18 +0000
Message-ID: <127902.c1023493155@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1023493155
X-GitHub-Login: SirensOfTitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into similar problems on `aarch64-darwin` here with my own emacs-mac overlay based on Yamamoto's work branch.  I can get successful builds, working libgccjit support, but graphical eventually segfaults (usually immediately, occasionally I can get as far as bringing up projectile before I beachball).  

I've tried trying different llvm versions to same effect.  I'll try building using Apple clang tonight and see where it gets me.
