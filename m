From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: 2.5pre20211007 -> 2.5pre20211126
Date: Mon, 29 Nov 2021 06:18:13 +0000
Message-ID: <147376.c981323782@nixpkgs.nixlore.dev>
In-Reply-To: <147376@nixpkgs.nixlore.dev>
References: <147376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147376#issuecomment-981323782
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
10f9a8e77d504354deafbcf7351a6d46d4528542 is the first bad commit
commit 10f9a8e77d504354deafbcf7351a6d46d4528542
Author: Eelco Dolstra <edolstra@gmail.com>
Date:   Fri Oct 15 16:52:37 2021 +0200

    Add a test for the non-blocking GC

 src/libstore/gc.cc       |  4 ++++
 tests/gc-non-blocking.sh | 33 +++++++++++++++++++++++++++++++++
 tests/local.mk           |  1 +
 3 files changed, 38 insertions(+)
 create mode 100644 tests/gc-non-blocking.sh
```
* https://github.com/NixOS/nix/pull/5149

cc @edolstra
