From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsNative: init
Date: Mon, 04 Sep 2023 13:02:18 +0000
Message-ID: <253261.c1705237055@nixpkgs.nixlore.dev>
In-Reply-To: <253261@nixpkgs.nixlore.dev>
References: <253261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253261#issuecomment-1705237055
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're looking for `pkgsBuildBuild` which is (build == host == target)

```
nix-repl> pkgsCross.aarch64-multiplatform.pkgsBuildBuild.hello
«derivation /nix/store/dyzlaidm3j18dqsfdfpixkpiljnclgx4-hello-2.12.1.drv»

nix-repl> pkgsBuildBuild.hello
«derivation /nix/store/dyzlaidm3j18dqsfdfpixkpiljnclgx4-hello-2.12.1.drv»

nix-repl> hello
«derivation /nix/store/dyzlaidm3j18dqsfdfpixkpiljnclgx4-hello-2.12.1.drv»
```
