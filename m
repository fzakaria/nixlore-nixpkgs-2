From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ethminer: provide a CUDA-free version
Date: Sun, 25 Apr 2021 12:11:45 +0000
Message-ID: <120588.c826314137@nixpkgs.nixlore.dev>
In-Reply-To: <120588@nixpkgs.nixlore.dev>
References: <120588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120588#issuecomment-826314137
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120588` at 12675a78 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- ethminer
- ethminer-cuda

  1 package built successfully:

- ethminer-free

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/ethminer/default.nix:83:5:
```
   |
83 |     license = licenses.gpl2;
   |     ^
```
