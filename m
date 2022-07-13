From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_x86=5F64-darwin:_fix_packages_that_won?= =?utf-8?q?=E2=80=99t_build?=
Date: Wed, 13 Jul 2022 14:31:03 +0000
Message-ID: <180931.c1183300676@nixpkgs.nixlore.dev>
In-Reply-To: <180931@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931#issuecomment-1183300676
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode Could you look at Trivy as part of this PR too, please? I suspect that should work now too: https://github.com/NixOS/nixpkgs/blob/09066922296d9ef06bfadb937b2560524dd10785/pkgs/tools/admin/trivy/default.nix#L52-L54

**Edit**: Sorry, I made this comment too quickly and just realized you called out Go packages as being worked on in https://github.com/NixOS/nixpkgs/pull/179622 . So maybe Trivy isn't relevant here in your PR? But I don't see Trivy being unmarked as broken in that PR either so I don't know where it belongs.
