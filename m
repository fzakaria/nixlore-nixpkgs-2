From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.lldClang: pass -lunwind if exceptions are enabled
Date: Fri, 14 May 2021 22:31:55 +0000
Message-ID: <123047.c841533945@nixpkgs.nixlore.dev>
In-Reply-To: <123047@nixpkgs.nixlore.dev>
References: <123047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123047#issuecomment-841533945
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -A pkgsLLVM.ncurses -A pkgsLLVM.abseil-cpp
/nix/store/dchgh8ql5zx30w80zwynl070lj52wgd9-ncurses-6.2-x86_64-unknown-linux-gnu
/nix/store/656fgp87vyv7nvmk7ng11iw78qlgwya8-abseil-cpp-x86_64-unknown-linux-gnu-20200923.3
```
