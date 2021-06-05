From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: symlink components needed for compilation to default places
Date: Sat, 05 Jun 2021 19:01:29 +0000
Message-ID: <125830.c855282019@nixpkgs.nixlore.dev>
In-Reply-To: <125830@nixpkgs.nixlore.dev>
References: <125830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125830#issuecomment-855282019
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125830` at d3095278 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- verilator

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/electronics/verilator/default.nix:39:5:
```
   |
39 |     license     = licenses.lgpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 125830` at d3095278 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- verilator
