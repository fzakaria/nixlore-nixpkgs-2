From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simgear: 2020.3.4 -> 2020.3.6
Date: Tue, 09 Mar 2021 19:38:09 +0000
Message-ID: <115594.c794355524@nixpkgs.nixlore.dev>
In-Reply-To: <115594@nixpkgs.nixlore.dev>
References: <115594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115594#issuecomment-794355524
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115594` at 5c343e09 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- simgear <https://gist.github.com/b08998b8d97cd90c2f947d7c76e0a8a3>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/simgear/default.nix:29:5:
```
   |
29 |     license = licenses.lgpl2;
   |     ^
```
