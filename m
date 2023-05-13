From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dovecot(v 2.3.20): flaky tests
Date: Sat, 13 May 2023 13:26:42 +0000
Message-ID: <231525.c1546652751@nixpkgs.nixlore.dev>
In-Reply-To: <231525@nixpkgs.nixlore.dev>
References: <231525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231525#issuecomment-1546652751
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. We also build the package locally and I don't think I've ever seen this. It seems to also build just fine on hydra, as well https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.dovecot.x86_64-linux.

So this is either something about `withPgSQL` or a difference between your build environment and others.
