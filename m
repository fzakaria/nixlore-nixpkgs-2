From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.29.1 -> 1.29.2
Date: Sat, 20 Feb 2021 00:31:02 +0000
Message-ID: <113738.c782478589@nixpkgs.nixlore.dev>
In-Reply-To: <113738@nixpkgs.nixlore.dev>
References: <113738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113738#issuecomment-782478589
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113738` at 7c6298ab run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- netdata <https://gist.github.com/8c9923023b21de125ddb6423e6f6130c>

  3 suggestions:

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
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/system/netdata/default.nix:3:45:
```
  |
3 | , curl, libcap,  libuuid, lm_sensors, zlib, fetchpatch
  |                                             ^
```
