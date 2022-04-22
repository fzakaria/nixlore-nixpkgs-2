From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RISC-V linux cross compilation failing since staging-next merge
Date: Fri, 22 Apr 2022 14:34:28 +0000
Message-ID: <169278.c1106578454@nixpkgs.nixlore.dev>
In-Reply-To: <169278@nixpkgs.nixlore.dev>
References: <169278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169278#issuecomment-1106578454
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it's a chance to bump the default stdenv for riscv64-linux to gcc11? I'd like to test if it works out.

It worked out way better than I anticipated, https://hydra.nichi.co/eval/707, the only major regression is gccForLibs failing, drowning the llvmPackages.
