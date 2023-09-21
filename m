From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replaceStdenv & pyhton & old gccStdenv & gcc10Stdenv
Date: Thu, 21 Sep 2023 07:00:47 +0000
Message-ID: <256433.c1728968653@nixpkgs.nixlore.dev>
In-Reply-To: <256433@nixpkgs.nixlore.dev>
References: <256433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256433#issuecomment-1728968653
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/8ec182e5704dfdbc6540d281e2a3bac38e4fa836/pkgs/development/compilers/gcc/common/libgcc.nix#L32-L35

You can test removing the conditional and testing 10 and older or you can lower the version by one and testing 10

If everything seems to work then you can make a PR
