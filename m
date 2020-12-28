From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] smesh, pythonPackages.{pythonocc-core,cadquery}: Fix building on darwin
Date: Mon, 28 Dec 2020 19:42:03 +0000
Message-ID: <107806.c751841317@nixpkgs.nixlore.dev>
In-Reply-To: <107806@nixpkgs.nixlore.dev>
References: <107806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107806#issuecomment-751841317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107806` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- cq-editor

  9 packages built:

- inkcut
- inkscape-extensions.inkcut
- python37Packages.cadquery
- python37Packages.enamlx
- python37Packages.pythonocc-core
- python38Packages.enamlx
- python38Packages.pythonocc-core
- python39Packages.enamlx
- python39Packages.pythonocc-core
```
rootdir: /build/source
plugins: flaky-3.7.0
collected 45 items
============================ no tests ran in 3.21s =============================
ERROR: Wrong expression passed to '-k': \
not test_turtle_launch \
and not test_umr_skip_cython \
and not test_umr_pathlist: at column 1: unexpected character "\"
cannot build derivation '/nix/store/n5y6cjihxrd3bip0whnngha6awgymfrd-python3.7-spyder-3.3.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wsv0ngmv33n4lpghdq8d13a3bw2l54d3-cq-editor-0.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8zw108br8blaavdr5xc96116zhnxq1mq-env.drv': 1 dependencies couldn't be built
```
