From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.eio:_init_at_0.10;_mtime:_1.4.0_?= =?utf-8?q?=E2=86=92_2.0.0;_iomux_init_at_0.3;_domain-local-await:_init_at?= =?utf-8?q?_0.2.0?=
Date: Thu, 11 May 2023 09:47:46 +0000
Message-ID: <230270.c1543685382@nixpkgs.nixlore.dev>
In-Reply-To: <230270@nixpkgs.nixlore.dev>
References: <230270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230270#issuecomment-1543685382
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, there are more failures after fixing these. I wonder if it's better to do it the other way around and introduce `mtime_2` and use that where possible
