From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsproxy: 0.37.4 -> 0.37.5
Date: Thu, 03 Jun 2021 16:06:15 +0000
Message-ID: <125518.c853987153@nixpkgs.nixlore.dev>
In-Reply-To: <125518@nixpkgs.nixlore.dev>
References: <125518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125518#issuecomment-853987153
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125518` at 14abe127 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dnsproxy

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/dnsproxy/default.nix:21:5:
```
   |
21 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 125518` at 14abe127 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dnsproxy

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/dnsproxy/default.nix:21:5:
```
   |
21 |     license = licenses.gpl3;
   |     ^
```
