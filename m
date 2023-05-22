From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-derivation.nix: allow equality-test of meta-check-failing derivations
Date: Mon, 22 May 2023 10:08:54 +0000
Message-ID: <213096.c1556937511@nixpkgs.nixlore.dev>
In-Reply-To: <213096@nixpkgs.nixlore.dev>
References: <213096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213096#issuecomment-1556937511
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What did you have in mind?

Just that it would be useful to be able to check whether Musl is supported on the current architecture, to opportunistically use static builds in some [special cases](https://github.com/NixOS/nixpkgs/pull/228712#issuecomment-1527459471).
