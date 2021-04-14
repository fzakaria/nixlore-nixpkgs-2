From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.09] postfix: 3.5.6 -> 3.5.10
Date: Wed, 14 Apr 2021 12:19:31 +0000
Message-ID: <119408.c819474333@nixpkgs.nixlore.dev>
In-Reply-To: <119408@nixpkgs.nixlore.dev>
References: <119408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119408#issuecomment-819474333
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to run `nix-build -A nixosTests.postfix` gives
```
error: value is a function while a set was expected, at /home/rschuetz/dev/nixpkgs/nixos/tests/postfix.nix:14:19
```
Do you know why? It is also the case before this change.
