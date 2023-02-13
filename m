From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.aarch64-multiplatform.neovim`
Date: Mon, 13 Feb 2023 21:11:09 +0000
Message-ID: <216079.c1428688831@nixpkgs.nixlore.dev>
In-Reply-To: <216079@nixpkgs.nixlore.dev>
References: <216079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216079#issuecomment-1428688831
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.aarch64-multiplatform.neovim` fails but it does not fail with your error on 7f610b4d3f6e6f695b1f5521862066c0ece79a5a

```
neovim-unwrapped-aarch64-unknown-linux-gnu> CMake Error at CMakeLists.txt:574 (message):
neovim-unwrapped-aarch64-unknown-linux-gnu>   Failed to find a Lua 5.1-compatible interpreter
```

```
neovim-ruby-env> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 2: /nix/store/zhzkrcwrcq09jh64da5i27zkxs75nz5k-ruby-aarch64-unknown-linux-gnu-2.7.7/bin/ruby: cannot execute binary file: Ex
ec format error
```


2 diffferent issues should be created
1 for bundlerEnv and one for neovim
