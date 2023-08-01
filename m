From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Tue, 01 Aug 2023 16:29:30 +0000
Message-ID: <246577.c1660679760@nixpkgs.nixlore.dev>
In-Reply-To: <246577@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#issuecomment-1660679760
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improved the commit message; building nix with pkgsLLVM also works on aarch64-linux. I've also got an aarch64-darwin build going but it's going to take a long time and the first time around failed in an LLVM test called `strip-preserve-atime` comparing timestamps; in the LLVM tests. It's the only failing LLVM test, I don't believe that's related. So I'm trying another build with `doCheckByDefault = false` to save some time.
