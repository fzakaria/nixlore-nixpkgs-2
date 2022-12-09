From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail to build RISC-V GNU Compiler Toolchain in NixOS;
Date: Fri, 09 Dec 2022 01:15:14 +0000
Message-ID: <205069.c1343707059@nixpkgs.nixlore.dev>
In-Reply-To: <205069@nixpkgs.nixlore.dev>
References: <205069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205069#issuecomment-1343707059
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may reference it in your configurations as `pkgs.callPackage ./riscv-gnu-toolchain.nix { }`, without having to import nixpkgs again. The git issue should be a nixpkgs problem, namely `nix-prefetch-git` might be doing something wrong.
