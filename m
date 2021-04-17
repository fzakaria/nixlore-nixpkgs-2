From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] featherpad: 0.10.0 -> 0.18.0
Date: Sat, 17 Apr 2021 02:03:42 +0000
Message-ID: <119675.c821749293@nixpkgs.nixlore.dev>
In-Reply-To: <119675@nixpkgs.nixlore.dev>
References: <119675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119675#issuecomment-821749293
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119675` at d791e96c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- featherpad

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/featherpad/default.nix:22:5:
```
   |
22 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 119675` at d791e96c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- featherpad
