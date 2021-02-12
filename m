From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icewm: 2.1.1 -> 2.1.2
Date: Fri, 12 Feb 2021 12:07:18 +0000
Message-ID: <112890.c778157194@nixpkgs.nixlore.dev>
In-Reply-To: <112890@nixpkgs.nixlore.dev>
References: <112890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112890#issuecomment-778157194
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112890` at 37264a97 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- icewm <https://gist.github.com/ca59ed7f15291f8d421ad64efa65c5f3>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/window-managers/icewm/default.nix:108:5:
```
    |
108 |     license = licenses.lgpl2;
    |     ^
```
