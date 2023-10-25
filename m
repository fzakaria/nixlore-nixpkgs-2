From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: remove assumption of exactly two cross stages
Date: Wed, 25 Oct 2023 19:46:47 +0000
Message-ID: <251299.c1779946024@nixpkgs.nixlore.dev>
In-Reply-To: <251299@nixpkgs.nixlore.dev>
References: <251299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251299#issuecomment-1779946024
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which will allow to eliminate all the `libcCrossChooser` and simply reuse `pkgs/stdenv/linux/default.nix` instead.

This is not describing this PR, but this actually sounds quite bad to me. The `linux` bootstrap is totally overfit to GCC, and the current cross bootstrapping works with LLVM or GCC.
