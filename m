From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman: 1.38 -> 1.39
Date: Wed, 10 Feb 2021 00:06:24 +0000
Message-ID: <112598.c776330078@nixpkgs.nixlore.dev>
In-Reply-To: <112598@nixpkgs.nixlore.dev>
References: <112598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112598#issuecomment-776330078
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112598` at 0122f51d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- connman <https://gist.github.com/8be6bb787653b879a47f087daaa6536f>
- connman-gtk <https://gist.github.com/45750260a950e2ca29dc04134551224e>
- connman-ncurses <https://gist.github.com/a217d0f447b8f8a6c3a4b2200ba7c04b>
- connmanFull <https://gist.github.com/ce1c44b7b4fa8b4fbeecb1fadca55ed1>
- connmanMinimal <https://gist.github.com/e841f6f49fde737ae822d831c1d8008b>
- connman_dmenu <https://gist.github.com/ba51710a2ae70242b50f7af9f3c49dc9>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/connman/connman.nix:169:5:
```
    |
169 |     license = licenses.gpl2;
    |     ^
```
