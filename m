From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2023-09-15 (python3: 3.10 -> 3.11)
Date: Thu, 28 Sep 2023 09:42:06 +0000
Message-ID: <251878.c1738821240@nixpkgs.nixlore.dev>
In-Reply-To: <251878@nixpkgs.nixlore.dev>
References: <251878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251878#issuecomment-1738821240
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect ac85b30804e28c0e9f1a3cf2694c52c4a5b82944 `python3Packages.breathe: 4.34.0 -> 4.35.0` broke `breathe` build in staging as:

```
           > applying patch /nix/store/dmbcdrjm61q5i0mndanj4zn8fkw7g5nj-de3504c81c7cefc87c8229743f93232ca00a685d.patch
           > patching file tests/test_renderer.py
           > Reversed (or previously applied) patch detected!  Assume -R? [n]
           > Apply anyway? [n]
           > Skipping patch.
           > 2 out of 2 hunks ignored -- saving rejects to file tests/test_renderer.py.rej
```

Proposed the change as: https://github.com/NixOS/nixpkgs/pull/257806
