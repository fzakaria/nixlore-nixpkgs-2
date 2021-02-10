From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.29.0 -> 1.29.1
Date: Wed, 10 Feb 2021 19:59:14 +0000
Message-ID: <112675.c776976701@nixpkgs.nixlore.dev>
In-Reply-To: <112675@nixpkgs.nixlore.dev>
References: <112675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112675#issuecomment-776976701
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112675` at 67a99570 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- netdata <https://gist.github.com/00122ba79595c89f28dfb80e056ddba1>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/system/netdata/default.nix:39:5:
```
   |
39 |     ./no-files-in-etc-and-var.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/system/netdata/default.nix:80:5:
```
   |
80 |     license = licenses.gpl3;
   |     ^
```
