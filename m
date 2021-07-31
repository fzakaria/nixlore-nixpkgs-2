From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sirula: init at unstable-2021-07-11
Date: Sat, 31 Jul 2021 21:42:43 +0000
Message-ID: <132241.c890406894@nixpkgs.nixlore.dev>
In-Reply-To: <132241@nixpkgs.nixlore.dev>
References: <132241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132241#issuecomment-890406894
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132241` at d4719df4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sirula

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/wayland/sirula/default.nix:29:5:
```
   |
29 |     license = with licenses; [ gpl3 ];
   |     ^
```
