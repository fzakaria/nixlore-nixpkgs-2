From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-derivation.nix: allow equality-test of meta-check-failing derivations
Date: Fri, 28 Apr 2023 11:55:13 +0000
Message-ID: <213096.c1527455149@nixpkgs.nixlore.dev>
In-Reply-To: <213096@nixpkgs.nixlore.dev>
References: <213096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213096#issuecomment-1527455149
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs are you still planning on looking at this? Just hit a case where it would be useful (`lib.meta.availableOn stdenv.hostPlatform pkgsStatic.stdenv.cc.libc`).
