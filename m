From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 8.9 -> 9.2
Date: Mon, 14 Dec 2020 21:52:09 +0000
Message-ID: <105615.c744733370@nixpkgs.nixlore.dev>
In-Reply-To: <105615@nixpkgs.nixlore.dev>
References: <105615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105615#issuecomment-744733370
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when running nix-review:
```
builder for '/nix/store/n6n8pvxb1417zq6n6y13ngp8vh8z3fyk-python3.8-cypari2-2.1.2.drv' failed with exit code 2; last 10 log lines:
  installing
  
  Usage:   
    pip install [options] <requirement specifier> [package-index-options] ...
    pip install [options] -r <requirements file> [package-index-options] ...
    pip install [options] [-e] <vcs project url> ...
    pip install [options] [-e] <local project path> ...
    pip install [options] <archive url/path> ...
  
  no such option: --build
cannot build derivation '/nix/store/q7xijhksb5lbb36wyb6m306smcxslcn7-python3.8-sagelib-9.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yfdhsgxzk16fyjip5fdz513vbmci3dk4-python3-3.8.6-env.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zynzncb0k79kzgqnmbw2f9b8sry4jdv7-sage-env.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rzcbcifk7zjk680z3mdw3w2v6i6vf8wh-sage-with-env-9.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/j1phkq8agnyyaxir1d39hrvvykry92jf-jupyter-kernels.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cf97h6gfpaiqq525zdygws17024m9wxv-sage-tests-9.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f7d2xn5s9mwwbkxjbwg9s2sxqy6l07id-sagedoc-9.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/a3dg580nclfjsg86crjjq8x1xvcqqg0q-sage-9.2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/xrcsav943264vg7f03nnb4dn5lfs28ay-sage-9.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3f9xmdiyakzmjr7wnfafvc5d5qd076s5-env.drv': 2 dependencies couldn't be built
[69 built (1 failed), 873 copied (7375.6 MiB), 1628.0 MiB DL]
error: build of '/nix/store/3f9xmdiyakzmjr7wnfafvc5d5qd076s5-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/105615
2 packages failed to build:
sage sageWithDoc
```
