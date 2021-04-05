From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 4.4.2 -> 4.4.3
Date: Mon, 05 Apr 2021 15:37:11 +0000
Message-ID: <118597.c813458749@nixpkgs.nixlore.dev>
In-Reply-To: <118597@nixpkgs.nixlore.dev>
References: <118597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118597#issuecomment-813458749
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118597` at bfcf7de5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- gmic-qt-krita

  1 package built successfully:

- krita

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/graphics/krita/default.nix:55:5:
```
   |
55 |     license = licenses.gpl2;
   |     ^
```
