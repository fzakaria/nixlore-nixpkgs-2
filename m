From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.rope: fix tests
Date: Mon, 22 Mar 2021 14:46:26 +0000
Message-ID: <117231.c804119687@nixpkgs.nixlore.dev>
In-Reply-To: <117231@nixpkgs.nixlore.dev>
References: <117231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117231#issuecomment-804119687
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117231` at dd1e228a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- spyder <https://gist.github.com/a5c6a8e0c4ed7a963b59c4a4e3d41fc1> (python38Packages.spyder)
- python39Packages.pyls-black <https://gist.github.com/e768c2fce0061a81730601682a3644d2>
- python39Packages.pyls-isort <https://gist.github.com/8641c25c022e6e172797fc7cca1f50ef>
- python39Packages.pyls-mypy <https://gist.github.com/1267646e51e1d2b97a16c87a16a1649b>
- python39Packages.pyls-spyder <https://gist.github.com/6bf23f336fa547527ba3e6bdb283013b>
- python39Packages.python-language-server <https://gist.github.com/8d479d129a3ff10b149e6240f0805a57>
- python39Packages.spyder <https://gist.github.com/8896729a65e3b36dab25bbb5df88ea74>

  12 packages built successfully:

- cq-editor
- nixpkgs-pytools (python38Packages.nixpkgs-pytools)
- python38Packages.pyls-black
- python38Packages.pyls-isort
- python38Packages.pyls-mypy
- python38Packages.pyls-spyder
- python38Packages.python-language-server
- python38Packages.rope
- python38Packages.spyder_3
- python39Packages.nixpkgs-pytools
- python39Packages.rope
- python39Packages.spyder_3

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/rope/default.nix:31:5:
```
   |
31 |     license = licenses.gpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117231` at f4068932 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- spyder <https://gist.github.com/638bb5309f6e246b8c341cad8d478966> (python38Packages.spyder)
- python39Packages.pyls-black <https://gist.github.com/363c073c75ef343972e02b03152f3f2f>
- python39Packages.pyls-isort <https://gist.github.com/6c4c9ececb4c0796b323c22ddc542010>
- python39Packages.pyls-mypy <https://gist.github.com/c68b054c8d63f365df9ade76f5f713ef>
- python39Packages.pyls-spyder <https://gist.github.com/170b39953598efa335b59d8f4c55aef3>
- python39Packages.python-language-server <https://gist.github.com/517939558ecc157adbd4ea257ec33b4f>
- python39Packages.spyder <https://gist.github.com/89793998a3006b4143265320a13fff7f>

  12 packages built successfully:

- cq-editor
- nixpkgs-pytools (python38Packages.nixpkgs-pytools)
- python38Packages.pyls-black
- python38Packages.pyls-isort
- python38Packages.pyls-mypy
- python38Packages.pyls-spyder
- python38Packages.python-language-server
- python38Packages.rope
- python38Packages.spyder_3
- python39Packages.nixpkgs-pytools
- python39Packages.rope
- python39Packages.spyder_3

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
