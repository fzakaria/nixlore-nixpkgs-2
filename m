From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: move `vala` to `buildInputs` to fix cross compilation
Date: Sat, 11 Mar 2023 01:20:48 +0000
Message-ID: <220583.c1464741070@nixpkgs.nixlore.dev>
In-Reply-To: <220583@nixpkgs.nixlore.dev>
References: <220583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220583#issuecomment-1464741070
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't fix cross

```
/nix/store/5ynbf6wszmggr0abwifdagrixgnya5vy-bash-5.2-p15/bin/bash: line 1: /nix/store/5r8pw7ib86ykqczan5xcp0g3y07fa1xi-vala-aarch64-unknown-linux-gnu-0.56.3/bin/vapigen-0.56: cannot execute binary file: Exec format error
```

And seems like I already fixed this issue 3 weeks ago but it isn't in master yet :D https://github.com/NixOS/nixpkgs/pull/215715/files#diff-c58fd8834e060fbd99d858f9aabfc647884ad80a8afba0b99fb5b9f1b0a0aad1
So please revert my change to this file so there won't be a merge conflict and the cross build won't be broken until staging is merged to master
