From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sbcl:_pull_darwin_fix_pending_upstream_inclusio?= =?utf-8?q?n_for_-fno-common_tool=E2=80=A6?=
Date: Thu, 21 Jul 2022 21:24:29 +0000
Message-ID: <179934.c1191949284@nixpkgs.nixlore.dev>
In-Reply-To: <179934@nixpkgs.nixlore.dev>
References: <179934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179934#issuecomment-1191949284
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposed possible fix as: https://github.com/NixOS/nixpkgs/pull/182377

It covers `_os_vm_page_size` with a backport where feasible and uses `-fcommon` for conflicting patch for older version.
