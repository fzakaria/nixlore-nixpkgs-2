From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.7.20 -> 0.7.21
Date: Wed, 02 Mar 2022 23:16:45 +0000
Message-ID: <162397.c1057486653@nixpkgs.nixlore.dev>
In-Reply-To: <162397@nixpkgs.nixlore.dev>
References: <162397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162397#issuecomment-1057486653
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:

```
builder for '/nix/store/vg7dr3zd7c5f2va5sw3x9sydf3xkyhn7-libsolv-0.7.21.drv' failed with exit code 1; last 10 log lines:
  4 out of 4 hunks ignored -- saving rejects to file src/solver.c.rej
  patching file src/solver.h
  Reversed (or previously applied) patch detected!  Assume -R? [n]
  Apply anyway? [n]
  Skipping patch.
  3 out of 3 hunks ignored -- saving rejects to file src/solver.h.rej
  patching file src/solverdebug.c
  patch unexpectedly ends in middle of line
  Hunk #1 FAILED at 130.
  1 out of 1 hunk FAILED -- saving rejects to file src/solverdebug.c.rej
cannot build derivation '/nix/store/hdasjl7z3yjmgj7v642z2gfmhv4jjxh5-micromamba-0.18.1.drv': 1 dependencies couldn't be built
```

looks like `micromamba`'s overridden `libsolv`'s patches won't apply now.
