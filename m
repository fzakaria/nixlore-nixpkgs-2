From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicad: include desktop, icon and mime files
Date: Sat, 10 Apr 2021 17:39:15 +0000
Message-ID: <119055.c817176456@nixpkgs.nixlore.dev>
In-Reply-To: <119055@nixpkgs.nixlore.dev>
References: <119055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119055#issuecomment-817176456
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119055` at 427edc8b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- kicad-small
- kicad-unstable-small

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/electronics/kicad/default.nix:262:5:
```
    |
262 |     license = lib.licenses.agpl3;
    |     ^
```
