From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/freebsd/cc: make overrideable fixing nixpkgs eval
Date: Sat, 10 Apr 2021 20:06:49 +0000
Message-ID: <119076.c817195736@nixpkgs.nixlore.dev>
In-Reply-To: <119076@nixpkgs.nixlore.dev>
References: <119076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119076#issuecomment-817195736
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, it's because `stdenv.cc.libc == null` on FreeBSD because we don't package a libc for that platform (or it's not part of the stdenv at least).
