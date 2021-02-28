From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcsfuse: 0.33.0 -> 0.33.2
Date: Sun, 28 Feb 2021 12:51:04 +0000
Message-ID: <114652.c787447462@nixpkgs.nixlore.dev>
In-Reply-To: <114652@nixpkgs.nixlore.dev>
References: <114652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114652#issuecomment-787447462
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114652` at 72fbd6b7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gcsfuse <https://gist.github.com/d51e03c421a7b034b21a404eaa75fe7a>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/filesystems/gcsfuse/default.nix:30:5:
```
   |
30 |     maintainers = [];
   |     ^
```
