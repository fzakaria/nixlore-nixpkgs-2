From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_LibreSSL:_3.5.3_=E2=86=92_3.5.4,_3.6.1_?= =?utf-8?q?=E2=86=92_3.6.2?=
Date: Tue, 14 Feb 2023 22:44:47 +0000
Message-ID: <216202.c1430490218@nixpkgs.nixlore.dev>
In-Reply-To: <216202@nixpkgs.nixlore.dev>
References: <216202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216202#issuecomment-1430490218
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what depends on libressl_3_4 again? can we maybe just build those things against something supported?

It’s not that easy, I opened #216207 for it. The main remaining blocker at this point are all currently packaged versions of `foundationdb`, and they are incompatible with newer LibreSSL. [There is a work in progress to package a newer version of FoundationDB and build it against OpenSSL](https://github.com/NixOS/nixpkgs/pull/215336#issuecomment-1428535512), but I don’t know if the older versions can just be dropped once that is complete.
