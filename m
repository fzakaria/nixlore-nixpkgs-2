From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.eio:_init_at_0.10;_mtime:_1.4.0_?= =?utf-8?q?=E2=86=92_2.0.0;_iomux_init_at_0.3;_domain-local-await:_init_at?= =?utf-8?q?_0.2.0?=
Date: Fri, 19 May 2023 10:59:22 +0000
Message-ID: <230270.c1554401363@nixpkgs.nixlore.dev>
In-Reply-To: <230270@nixpkgs.nixlore.dev>
References: <230270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230270#issuecomment-1554401363
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `mtime_1` directly in packages not in the `ocamlPackages` set and did the same thing you did when in the set.

I fixed some more failures now and rebased on master. We probably want to squash so that we have the following commits:

- `ocamlPackages.mtime: 1.2.0 -> 2.0.0`
- `ocamlPackages.iomux: init at 0.3`
- `ocamlPackages.eio: init at 0.9`
