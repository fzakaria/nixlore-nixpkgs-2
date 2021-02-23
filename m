From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_coq=5F8=5F13:_8.13.0_=E2=86=92_8.13.1?=
Date: Tue, 23 Feb 2021 10:03:00 +0000
Message-ID: <114089.c784052950@nixpkgs.nixlore.dev>
In-Reply-To: <114089@nixpkgs.nixlore.dev>
References: <114089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114089#issuecomment-784052950
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114089` at e5ca0971 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- coq_8_13 <https://gist.github.com/fbb69bf90389eb1952511afae5cb2a3e>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/science/logic/coq/default.nix:180:5:
```
    |
180 |     license = licenses.lgpl21;
    |     ^
```
--------

Result of `nixpkgs-review pr 114089` at e5ca0971 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- coq_8_13 <https://gist.github.com/5009c0f97ceba071f4932b23e4db531e>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/science/logic/coq/default.nix:180:5:
```
    |
180 |     license = licenses.lgpl21;
    |     ^
```
