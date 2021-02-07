From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apk-tools: 2.10.5 -> 2.12.2; fix cross
Date: Sun, 07 Feb 2021 20:57:36 +0000
Message-ID: <112330.c774760898@nixpkgs.nixlore.dev>
In-Reply-To: <112330@nixpkgs.nixlore.dev>
References: <112330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112330#issuecomment-774760898
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112330` at 4bf08f27 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- alpine-make-vm-image <https://gist.github.com/4153902547c7bcbb402dfef6ea337276>
- apk-tools <https://gist.github.com/33ecefeca415e95fcdc67a800ef20324>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/package-management/apk-tools/default.nix:42:5:
```
   |
42 |     license = licenses.gpl2;
   |     ^
```
