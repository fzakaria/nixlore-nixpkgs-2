From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_sile:_0.13.3_=E2=86=92_0.14.1?=
Date: Sat, 06 Aug 2022 04:57:08 +0000
Message-ID: <185330.c1207146909@nixpkgs.nixlore.dev>
In-Reply-To: <185330@nixpkgs.nixlore.dev>
References: <185330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185330#issuecomment-1207146909
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:
```
! SILE.registerCommand() was deprecated in SILE v0.14.0. Please use class:registerCommand() instead.
Commands are being scoped to the document classes they are loaded into rather than being globals.

 at     <nowhere>
```
When running `sile --help`. Why is that?
