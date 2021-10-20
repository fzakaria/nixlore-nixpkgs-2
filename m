From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xinit: fix cross-compiling
Date: Wed, 20 Oct 2021 02:51:05 +0000
Message-ID: <141903.c947274533@nixpkgs.nixlore.dev>
In-Reply-To: <141903@nixpkgs.nixlore.dev>
References: <141903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141903#issuecomment-947274533
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mesa cross will be fixed by https://github.com/NixOS/nixpkgs/pull/138569 (in staging https://nixpk.gs/pr-tracker.html?pr=138569)

i tested `nix build ".#pkgsCross.aarch64-multiplatform.xorg.xinit"` on staging with this pr applied and it worked


ignore the error i posted, i built in the wrong nixpkgs.
