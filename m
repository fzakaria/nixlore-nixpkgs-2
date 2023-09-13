From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_treewide:_vendorSha256_=E2=86=92_vendorHash?=
Date: Wed, 13 Sep 2023 04:43:46 +0000
Message-ID: <254879.c1716936226@nixpkgs.nixlore.dev>
In-Reply-To: <254879@nixpkgs.nixlore.dev>
References: <254879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254879#issuecomment-1716936226
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rerunning the rewrite with:

`find pkgs/ -type f -exec sed -i 's/vendorSha256 = "sha256/vendorHash = "sha256/' {};`
