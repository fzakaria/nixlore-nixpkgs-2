From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.ocamlformat:_0.26.0_=E2=86=92_0.2?= =?utf-8?q?6.1?=
Date: Tue, 26 Sep 2023 14:33:17 +0000
Message-ID: <257454.c1735670713@nixpkgs.nixlore.dev>
In-Reply-To: <257454@nixpkgs.nixlore.dev>
References: <257454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257454#issuecomment-1735670713
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The third commit redefines ocamlformat-rpc-lib to use the same version as ocamlformat and ocamlformat-lib. The value for the default version is now specified in `generic.nix`.
This allows to update the three packages at once and introduce a common version override mechanism for them.
