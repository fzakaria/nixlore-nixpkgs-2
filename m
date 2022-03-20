From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/ssh:_undeprecate_knownHosts.=C2=ABname?= =?utf-8?q?=C2=BB.hostNames?=
Date: Sun, 20 Mar 2022 03:51:04 +0000
Message-ID: <164800.c1073160615@nixpkgs.nixlore.dev>
In-Reply-To: <164800@nixpkgs.nixlore.dev>
References: <164800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164800#issuecomment-1073160615
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

described by infinisil in https://github.com/NixOS/nixpkgs/pull/155517#issuecomment-1069967355: adding multiple host keys for a single host name without having to resort to generating bogus `known_hosts` lines or specifying IPs instead of readable names. that use case is probably best served like this, adding `extraPublicKey{,Files}` options could also work but implicitly excludes ssh servers that present different host keys depending on the IP used (eg when multihoming).
