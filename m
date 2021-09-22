From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_8, llvm_9, llvm_10: apply upstream fix for gcc-11
Date: Wed, 22 Sep 2021 23:09:18 +0000
Message-ID: <139022.c925392280@nixpkgs.nixlore.dev>
In-Reply-To: <139022@nixpkgs.nixlore.dev>
References: <139022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139022#issuecomment-925392280
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other llvm versions build without this change. Tested locally as: `nix build -f . --no-link llvm_{5..13}`.

`llvm_5` needs slightly different tweak: https://github.com/NixOS/nixpkgs/pull/139008
