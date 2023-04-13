From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel fails to build in clang stdenv
Date: Thu, 13 Apr 2023 16:29:53 +0000
Message-ID: <216047.c1507257961@nixpkgs.nixlore.dev>
In-Reply-To: <216047@nixpkgs.nixlore.dev>
References: <216047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216047#issuecomment-1507257961
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might be interested in the toolchain we are using in the [rules_ll flake](https://github.com/eomii/rules_ll/blob/main/flake.nix) which wraps Bazel in a Clang/LLVM toolchain.
