From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgccjit: use current gcc version
Date: Fri, 26 Feb 2021 09:46:57 +0000
Message-ID: <111166.c786534899@nixpkgs.nixlore.dev>
In-Reply-To: <111166@nixpkgs.nixlore.dev>
References: <111166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111166#issuecomment-786534899
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work if you add `langJit` to the inherit statement at https://github.com/nixos/nixpkgs/blob/master/pkgs/development/compilers/gcc/10/default.nix#L184, as #94637 did for gcc 9?
