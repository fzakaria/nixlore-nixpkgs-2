From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.tubeup: 0.0.21 -> 0.0.23
Date: Sun, 14 Feb 2021 23:11:05 +0000
Message-ID: <113162.c778857971@nixpkgs.nixlore.dev>
In-Reply-To: <113162@nixpkgs.nixlore.dev>
References: <113162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113162#issuecomment-778857971
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113162` at 8ace1f29 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.tubeup <https://gist.github.com/23636fd2e29a95a4f8f0fe603a6fa306>
- python38Packages.tubeup <https://gist.github.com/e794fed6934e64a6bfd7e010a361f092>
- python39Packages.tubeup <https://gist.github.com/794a864c84244f85c9247c3dfa1ec160>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/tubeup/default.nix:35:5:
```
   |
35 |     license = licenses.gpl3;
   |     ^
```
