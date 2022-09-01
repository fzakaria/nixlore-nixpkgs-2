From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre: fix on ppc(64)
Date: Thu, 01 Sep 2022 15:18:27 +0000
Message-ID: <189278.c1234427296@nixpkgs.nixlore.dev>
In-Reply-To: <189278@nixpkgs.nixlore.dev>
References: <189278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189278#issuecomment-1234427296
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is still some other ppc64 stdenv stuff that needs to be upstreamed. The bootstrap files, teaching the bintools wrapper where to find the libc and teaching openssl 1.x & the python wrapper about gnuelfabiv2 are the ones I have locally. I was stuck on ELF ABI problems for awhile but the recent #182807 helped alot with that.

bootstrap files were started in #177001, @minijackson iunno how much more you have lined up for PRs already but I hope I'm not stepping on your toes too much by opening afew drafts! I'm very excited about ppc64 support :sweat_smile:.
