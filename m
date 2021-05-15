From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 15 May 2021 12:41:33 +0000
Message-ID: <122068.c841653420@nixpkgs.nixlore.dev>
In-Reply-To: <122068@nixpkgs.nixlore.dev>
References: <122068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122068#issuecomment-841653420
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We seem to use the full dir variants everywhere in the patch which seems to work, so I'm sticking to that for now.

Yeah, +1 for that, given that this already works `${COMPILER_RT_INSTALL_PATH}` has to be empty or something pointing to `/` and I think that is intentional as the rest wouldn't work with multiple outputs:
https://github.com/NixOS/nixpkgs/blob/7869d1654517c028aa76fc1dedc9b5ac301a867a/pkgs/development/compilers/llvm/12/compiler-rt/gnu-install-dirs.patch#L73-L76

Thanks for the PR!
