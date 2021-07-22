From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsproxy: 0.38.2 -> 0.38.3
Date: Thu, 22 Jul 2021 00:30:16 +0000
Message-ID: <130917.c884582655@nixpkgs.nixlore.dev>
In-Reply-To: <130917@nixpkgs.nixlore.dev>
References: <130917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130917#issuecomment-884582655
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130917` at 0c98dd91 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 130917` at 0c98dd91 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
