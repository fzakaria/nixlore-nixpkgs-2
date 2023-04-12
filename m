From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: #209870 broke `llvmPackages_13.compiler-rt-libc`
Date: Wed, 12 Apr 2023 03:02:27 +0000
Message-ID: <225779.c1504497091@nixpkgs.nixlore.dev>
In-Reply-To: <225779@nixpkgs.nixlore.dev>
References: <225779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225779#issuecomment-1504497091
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I can't reproduce this at 6c108c5a7208cf26c5b1048ce6f7b82f1a10b22c (which was `origin/master` a few hours ago).~~

```
nix@moore:/git/nixpkgs$ git rev-parse HEAD
6c108c5a7208cf26c5b1048ce6f7b82f1a10b22c
nix@moore:/git/nixpkgs$ nix build -f . -L llvmPackages_13.compiler-rt-libc
nix@moore:/git/nixpkgs$
```

~~@alyssais, could you tell me at what commit the failure occurred?~~

Oh for crying out loud I've been building on the wrong branch.
