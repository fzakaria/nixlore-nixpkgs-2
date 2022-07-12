From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"release:_add_tests.packageTestsForChann?= =?utf-8?q?elBlockers.curl.withCh=E2=80=A6?=
Date: Tue, 12 Jul 2022 12:31:39 +0000
Message-ID: <181214.c1181702939@nixpkgs.nixlore.dev>
In-Reply-To: <181214@nixpkgs.nixlore.dev>
References: <181214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181214#issuecomment-1181702939
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eval-lib-tests failure is unrelated

`error: derivation '/nix/store/vhik5ga2hpixpjwzw1jhnil9fq9cvzj7-autoconf-2.71.drv' requires non-existent output 'out' from input derivation '/nix/store/bsi5ibvsl7xzjv5kyiqh5lafg07l4z59-bash-5.1-p16.drv'`

https://github.com/NixOS/nix/issues/6572
