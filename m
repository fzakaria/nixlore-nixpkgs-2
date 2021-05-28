From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apfel: 3.0.4 -> 3.0.5
Date: Fri, 28 May 2021 01:17:02 +0000
Message-ID: <124714.c850043456@nixpkgs.nixlore.dev>
In-Reply-To: <124714@nixpkgs.nixlore.dev>
References: <124714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124714#issuecomment-850043456
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124714` at 3577a842 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- apfel
- apfelgrid
- xfitter

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/physics/apfel/default.nix:20:5:
```
   |
20 |     license     = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 124714` at 3577a842 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- apfelgrid
- xfitter

  1 package built successfully:

- apfel
