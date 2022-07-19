From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makePkgconfigItem: init new function to generate pc files
Date: Tue, 19 Jul 2022 01:18:18 +0000
Message-ID: <178567.c1188490593@nixpkgs.nixlore.dev>
In-Reply-To: <178567@nixpkgs.nixlore.dev>
References: <178567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178567#issuecomment-1188490593
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

files which should be converted

```
pkgs/development/libraries/v8/8_x.nix
pkgs/development/libraries/leveldb/default.nix
pkgs/development/libraries/wayland/default.nix
pkgs/development/libraries/snappy/default.nix
pkgs/development/libraries/v8/default.nix
pkgs/development/libraries/dxflib/default.nix
pkgs/development/libraries/lmdb/default.nix
pkgs/development/libraries/science/math/tensorflow/bin.nix
pkgs/development/libraries/science/math/openblas/default.nix
pkgs/development/libraries/mesa/stubs.nix
pkgs/development/web/nodejs/nodejs.nix
pkgs/applications/misc/mupdf/default.nix
pkgs/applications/misc/mupdf/1.17.nix
pkgs/development/python-modules/tensorflow/default.nix
pkgs/development/interpreters/lua-5/interpreter.nix
pkgs/build-support/alternatives/lapack/default.nix
pkgs/build-support/alternatives/blas/default.nix
pkgs/misc/apulse/pressureaudio.nix
``` 

`rg -C5 "cat.+pkgconfig.+\.pc"`
