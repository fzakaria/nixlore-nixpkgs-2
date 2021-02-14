From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Sun, 14 Feb 2021 21:13:20 +0000
Message-ID: <113122.c778842767@nixpkgs.nixlore.dev>
In-Reply-To: <113122@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#issuecomment-778842767
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are you able to build with the toolchain? When I try to build `pkgsCross.aarch64-android-prebuilt.stdenv.cc` or `pkgsCross.armv7a-android-prebuilt.stdenv.cc` I get:
```
cc1: error: no include path in which to search for stdc-predef.h
```
(Not saying this is a regression, I also get this error before your changes)
