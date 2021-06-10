From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qcachegrind: fix fatal Could not find the Qt platform plugin "xcb" in ""
Date: Thu, 10 Jun 2021 04:45:40 +0000
Message-ID: <126392.c858295543@nixpkgs.nixlore.dev>
In-Reply-To: <126392@nixpkgs.nixlore.dev>
References: <126392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126392#issuecomment-858295543
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126392` at 5e221e25 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- qcachegrind

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/analysis/qcachegrind/default.nix:42:5:
```
   |
42 |     license = licenses.gpl2;
   |     ^
```
