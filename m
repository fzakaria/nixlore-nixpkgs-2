From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradm: 3.1-201903191516 -> 3.1-202012071814
Date: Fri, 19 Feb 2021 10:38:18 +0000
Message-ID: <113675.c781991200@nixpkgs.nixlore.dev>
In-Reply-To: <113675@nixpkgs.nixlore.dev>
References: <113675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113675#issuecomment-781991200
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113675` at 649022af run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gradm <https://gist.github.com/f9a283caf657af1223c404c2bdf0d149>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/gradm/default.nix:47:5:
```
   |
47 |     license     = licenses.gpl2;
   |     ^
```
