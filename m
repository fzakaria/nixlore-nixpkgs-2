From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim.rubyEnv: fix cross
Date: Wed, 26 Jul 2023 04:36:57 +0000
Message-ID: <245477.c1650967664@nixpkgs.nixlore.dev>
In-Reply-To: <245477@nixpkgs.nixlore.dev>
References: <245477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245477#issuecomment-1650967664
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.aarch64-multiplatform.neovim`
```
neovim> Generating remote plugin manifest
neovim> /nix/store/wz9ybagvr1pwya5cwv9wr9pg9aillc4f-neovim-0.9.1/bin/nvim-wrapper: line 28: /nix/store/pvyd9bycb738n5wvm25yr0a3p67w2q4w-neovim-unwrapped-aarch64-unknown-linux-gnu-0.9.1/bin/nvim: cannot execute binary file: Exec format error
neovim> /nix/store/wz9ybagvr1pwya5cwv9wr9pg9aillc4f-neovim-0.9.1/bin/nvim-wrapper: line 28: /nix/store/pvyd9bycb738n5wvm25yr0a3p67w2q4w-neovim-unwrapped-aarch64-unknown-linux-gnu-0.9.1/bin/nvim: Success
neovim> Generating rplugin.vim failed!
```
