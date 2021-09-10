From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k4dirstat: 3.2.2 -> 3.3.0
Date: Fri, 10 Sep 2021 20:18:22 +0000
Message-ID: <137255.c917185977@nixpkgs.nixlore.dev>
In-Reply-To: <137255@nixpkgs.nixlore.dev>
References: <137255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137255#issuecomment-917185977
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137255` at 2b9626ef run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- k4dirstat

  2 suggestions:

- warning: unused-argument

Unused argument: `kdoctools`.
Near pkgs/applications/misc/k4dirstat/default.nix:4:3:
```
  |
4 | , kdoctools
  |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/k4dirstat/default.nix:37:5:
```
   |
37 |     license = licenses.gpl2;
   |     ^
```
