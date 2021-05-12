From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdivecomputer: 0.6.0 -> 0.7.0
Date: Wed, 12 May 2021 05:26:20 +0000
Message-ID: <122677.c839453253@nixpkgs.nixlore.dev>
In-Reply-To: <122677@nixpkgs.nixlore.dev>
References: <122677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122677#issuecomment-839453253
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122677` at 93c95d75 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libdivecomputer

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libdivecomputer/default.nix:18:5:
```
   |
18 |     license = licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 122677` at 93c95d75 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libdivecomputer

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libdivecomputer/default.nix:18:5:
```
   |
18 |     license = licenses.lgpl21;
   |     ^
```
