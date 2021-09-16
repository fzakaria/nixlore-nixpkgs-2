From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyscf: backport of h5py fixes
Date: Thu, 16 Sep 2021 12:40:06 +0000
Message-ID: <138130.c920865434@nixpkgs.nixlore.dev>
In-Reply-To: <138130@nixpkgs.nixlore.dev>
References: <138130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138130#issuecomment-920865434
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138130` at 59409701 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyscf
- python39Packages.pyscf

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pyscf/default.nix:16:15:
```
   |
16 |   patches = [ ./h5py.patch ];
   |               ^
```
