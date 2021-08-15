From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yad: 9.0 -> 10.1
Date: Sun, 15 Aug 2021 07:32:03 +0000
Message-ID: <133911.c899009276@nixpkgs.nixlore.dev>
In-Reply-To: <133911@nixpkgs.nixlore.dev>
References: <133911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133911#issuecomment-899009276
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133911` at 7f2e3b9a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- mpvScripts.convert
- yad

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/yad/default.nix:46:5:
```
   |
46 |     license = licenses.gpl3;
   |     ^
```
