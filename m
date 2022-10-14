From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.10.0_=E2=86=92_2.10.2?=
Date: Fri, 14 Oct 2022 12:42:25 +0000
Message-ID: <195748.c1278958407@nixpkgs.nixlore.dev>
In-Reply-To: <195748@nixpkgs.nixlore.dev>
References: <195748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195748#issuecomment-1278958407
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke stdenv bootstrapping on darwin:
https://hydra.nixos.org/log/c1xy2yq1rglnahjzgkrb2g2hg6y8rr5k-libxml2-2.10.2.drv
https://hydra.nixos.org/log/qv843asd2ddf7f3l04kgcqcg89iwrxzp-libxml2-2.10.2.drv

/cc PR #195862
