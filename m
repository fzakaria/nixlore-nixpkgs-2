From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow overriding common.nix
Date: Fri, 13 Jan 2023 17:51:38 +0000
Message-ID: <210325.r1248158829@nixpkgs.nixlore.dev>
In-Reply-To: <210325@nixpkgs.nixlore.dev>
References: <210325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210325#pullrequestreview-1248158829
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

i checked the outputs of the cross build with diffoscope and there were no differences

also confirmed the drv differences with
`nix-diff $(nix eval --raw "nixpkgs/$(git merge-base master HEAD)#pkgsCross.aarch64-multiplatform.glibc.drvPath") $(nix eval --raw ".#pkgsCross.aarch64-multiplatform.glibc.drvPath")`

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
