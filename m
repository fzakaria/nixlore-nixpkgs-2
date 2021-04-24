From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libchewing: 0.5.1 -> unstable-2020-06-27
Date: Sat, 24 Apr 2021 00:48:06 +0000
Message-ID: <120480.c826007138@nixpkgs.nixlore.dev>
In-Reply-To: <120480@nixpkgs.nixlore.dev>
References: <120480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120480#issuecomment-826007138
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120480` at 5fa5b00b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- chewing-editor
- fcitx-engines.chewing
- libchewing

--------

Result of `nixpkgs-review pr 120480` at 5fa5b00b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- chewing-editor
- fcitx-engines.chewing
- libchewing

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libchewing/default.nix:21:5:
```
   |
21 |     license = licenses.lgpl21;
   |     ^
```
