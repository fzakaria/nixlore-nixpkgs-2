From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv/generic/setup.sh: enable parallel installs for parallel builds
Date: Tue, 21 Feb 2023 21:54:55 +0000
Message-ID: <217568.c1439140114@nixpkgs.nixlore.dev>
In-Reply-To: <217568@nixpkgs.nixlore.dev>
References: <217568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217568#issuecomment-1439140114
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is a consensus it's a useful change I think it would be worthwile to have a hydra run before merge to `staging`.

While building `system` I encountered at least the following failures:
- [x] `net-snmp`: relinking fails
- [x] `xfsprogs`: missing dependencies in install rules
- [x] `ocaml`: missing dependencies in install rules

More failures from hydra run:
- [x] subversion: relinking fails
- [x] `eresi`: missing dependencies
 - [x] `s9fes`: missing dependencies
 - [x] `vpnc`: missing depends
