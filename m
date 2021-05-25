From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Coq elpi 1.10.1
Date: Tue, 25 May 2021 09:10:02 +0000
Message-ID: <124350.c847696427@nixpkgs.nixlore.dev>
In-Reply-To: <124350@nixpkgs.nixlore.dev>
References: <124350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124350#issuecomment-847696427
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124350` at ec2e9166 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- coqPackages.coq-elpi
- coqPackages.hierarchy-builder
- coqPackages.mathcomp-analysis

--------

Result of `nixpkgs-review pr 124350` at ec2e9166 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- coqPackages.coq-elpi
- coqPackages.hierarchy-builder
- coqPackages.mathcomp-analysis

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/coq-modules/coq-elpi/default.nix:50:5:
```
   |
50 |     license = licenses.lgpl21;
   |     ^
```
