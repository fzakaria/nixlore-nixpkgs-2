From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.bespon: 0.5.0 -> 0.6.0
Date: Mon, 08 Feb 2021 07:48:53 +0000
Message-ID: <112369.c774945292@nixpkgs.nixlore.dev>
In-Reply-To: <112369@nixpkgs.nixlore.dev>
References: <112369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112369#issuecomment-774945292
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112369` at 8feef7d6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- codebraid <https://gist.github.com/811a4c789a04ac16ad19ea3acac9c342>
- python37Packages.bespon <https://gist.github.com/d091fdaf29def446f33b43394fb3f2a4>
- python38Packages.bespon <https://gist.github.com/39490e619143c378df310e9c0bea8d99>
- python39Packages.bespon <https://gist.github.com/2e7b77ba0e13c987855befb4946c53d3>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/bespon/default.nix:23:5:
```
   |
23 |     license = licenses.lgpl3;
   |     ^
```
