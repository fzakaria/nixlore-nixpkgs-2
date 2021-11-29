From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: bootstrap riscv64-linux (Step 1)
Date: Mon, 29 Nov 2021 21:00:13 +0000
Message-ID: <115406.c982018401@nixpkgs.nixlore.dev>
In-Reply-To: <115406@nixpkgs.nixlore.dev>
References: <115406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115406#issuecomment-982018401
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's done building and I can match result hashes with my own build.

But how can we reference these tools by `tarball.nixos.org` like others?
https://github.com/NixOS/nixpkgs/blob/33da2dcc496668974369e15667db2c47e2dde6b7/pkgs/stdenv/linux/bootstrap-files/aarch64.nix#L3

Do we need someone manually upload build results of [`busybox`](https://hydra.nixos.org/build/159891432) and [`bootstrap-tools.tar.xz`](https://hydra.nixos.org/build/159891436)?
