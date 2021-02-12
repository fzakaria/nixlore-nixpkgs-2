From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apfs-fuse: 2019-07-23 -> 2020-09-28
Date: Fri, 12 Feb 2021 20:12:56 +0000
Message-ID: <112937.c778428410@nixpkgs.nixlore.dev>
In-Reply-To: <112937@nixpkgs.nixlore.dev>
References: <112937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112937#issuecomment-778428410
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112937` at 637003d6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- apfs-fuse <https://gist.github.com/4a81af6022edd0f3063532fd2b63f609>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/apfs-fuse/default.nix:25:5:
```
   |
25 |     license     = licenses.gpl2;
   |     ^
```
