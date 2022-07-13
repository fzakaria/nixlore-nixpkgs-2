From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchzip: force UTF-8 compatible locale to unpack non-ASCII symbols
Date: Wed, 13 Jul 2022 19:11:53 +0000
Message-ID: <176253.c1183582607@nixpkgs.nixlore.dev>
In-Reply-To: <176253@nixpkgs.nixlore.dev>
References: <176253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176253#issuecomment-1183582607
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgsCross.aarch64-android.stdenv

Good catch! I always wondered why we defined it non-null on musl (where it does not break, but builds unused glibc and locales). Proposed the fix as: https://github.com/NixOS/nixpkgs/pull/181384
