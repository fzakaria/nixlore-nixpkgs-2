From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musl: Trivial binaries built with musl will fault on nixos
Date: Sat, 01 Aug 2020 19:18:39 +0000
Message-ID: <94228.c667575607@nixpkgs.nixlore.dev>
In-Reply-To: <94228@nixpkgs.nixlore.dev>
References: <94228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94228#issuecomment-667575607
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also affects non static builds. The most obvious way to compile something with musl, i. e. `musl-gcc test.c` will result in a binary which segfaults, because it has the wrong interpreter set.
