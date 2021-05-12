From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kbdd: unstable-2017-01-30 -> unstable-2021-04-26
Date: Wed, 12 May 2021 20:59:52 +0000
Message-ID: <122768.c840093005@nixpkgs.nixlore.dev>
In-Reply-To: <122768@nixpkgs.nixlore.dev>
References: <122768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122768#issuecomment-840093005
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122768` at bf005f31 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kbdd

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/window-managers/kbdd/default.nix:20:5:
```
   |
20 |     license = lib.licenses.gpl2;
   |     ^
```
