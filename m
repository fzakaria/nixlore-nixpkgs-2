From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] dino: 0.2.0 -> 0.2.1
Date: Mon, 07 Jun 2021 20:37:36 +0000
Message-ID: <126120.c856240613@nixpkgs.nixlore.dev>
In-Reply-To: <126120@nixpkgs.nixlore.dev>
References: <126120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126120#issuecomment-856240613
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126120` at a5ea9898 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dino

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/instant-messengers/dino/default.nix:85:5:
```
   |
85 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/instant-messengers/dino/default.nix:7:3:
```
  |
7 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 126120` at a5ea9898 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dino
