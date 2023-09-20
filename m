From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dub: 1.30.0 -> 1.33.0
Date: Wed, 20 Sep 2023 08:47:38 +0000
Message-ID: <256166.c1727257916@nixpkgs.nixlore.dev>
In-Reply-To: <256166@nixpkgs.nixlore.dev>
References: <256166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256166#issuecomment-1727257916
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would break the build of the "Literate" package:

```
dub --root=lit/tangle build
    Starting Performing "debug" build using ldc2 for x86_64.
Error /homeless-shelter: Permission denied
make: *** [Makefile:11: bin/tangle] Error 2
```

Want to fix up that package to set HOME?  (Or maybe there's a better solution?)
