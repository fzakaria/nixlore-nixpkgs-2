From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: enable strictDeps in bootstrap packages
Date: Sun, 22 May 2022 17:05:02 +0000
Message-ID: <173909.c1133935680@nixpkgs.nixlore.dev>
In-Reply-To: <173909@nixpkgs.nixlore.dev>
References: <173909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173909#issuecomment-1133935680
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg eval

the failure is unrelated and gitMinimal builds locally

```
Test Summary Report-------------------
t2200-add-update.sh                              (Wstat: 256 Tests: 17 Failed: 1)
  Failed test:  15  Non-zero exit status: 1
Files=949, Tests=24140, 57 wallclock secs ( 9.29 usr  3.23 sys + 544.43 cusr 1176.85 csys = 1733.80 CPU)Result: FAILmake[1]: *** [Makefile:56: prove] Error 1make[1]: Leaving directory '/build/git-2.36.0/t'make: *** [Makefile:2949: test] Error 2error: builder for '/nix/store/ay96gmi1fn62vqjhhcr2vkpkya74k3h7-git-minimal-2.36.0.drv' failed with exit code 2;       last 10 log lines:       > Test Summary Report       > -------------------       > t2200-add-update.sh                              (Wstat: 256 Tests: 17 Failed: 1)       >   Failed test:  15       >   Non-zero exit status: 1       > Files=949, Tests=24140, 57 wallclock secs ( 9.29 usr  3.23 sys + 544.43 cusr 1176.85 csys = 1733.80 CPU)       > Result: FAIL       > make[1]: *** [Makefile:56: prove] Error 1       > make[1]: Leaving directory '/build/git-2.36.0/t'       > make: *** [Makefile:2949: test] Error 2       For full logs, run 'nix log /nix/store/ay96gmi1fn62vqjhhcr2vkpkya74k3h7-git-minimal-2.36.0.drv'.
```

bash was built succesfully on all ofborg platforms
