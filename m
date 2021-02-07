From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clight: 4.1 -> 4.2
Date: Sun, 07 Feb 2021 06:26:44 +0000
Message-ID: <112254.c774613816@nixpkgs.nixlore.dev>
In-Reply-To: <112254@nixpkgs.nixlore.dev>
References: <112254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112254#issuecomment-774613816
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112254` at 6e1d9046 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- clight <https://gist.github.com/7c16ee9687d18f2688d642629a571673>
- clightd <https://gist.github.com/3e9f6393f0348e4cf3c5b35224d6376f>

  2 warnings produced:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/clight/clightd.nix:81:5:
```
   |
81 |     license = licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/clight/default.nix:56:5:
```
   |
56 |     license = licenses.gpl3;
   |     ^
```
