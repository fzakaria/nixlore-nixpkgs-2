From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventstat: 0.04.11 -> 0.04.12
Date: Fri, 30 Apr 2021 10:02:26 +0000
Message-ID: <121253.c829986494@nixpkgs.nixlore.dev>
In-Reply-To: <121253@nixpkgs.nixlore.dev>
References: <121253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121253#issuecomment-829986494
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121253` at aeb06a0d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- eventstat

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/eventstat/default.nix:18:5:
```
   |
18 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 121253` at aeb06a0d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- eventstat
