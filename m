From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sun, 17 Mar 2024 10:43:17 +0000
Message-ID: <178717.rc1527470004@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1527355552@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1527355552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1527470004
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixops/default.nix b/nixos/tests/nixops/default.nix

It's a piece of dead code inside a let-in block. Removing it doesn't change the expression.

The removal is part of the transition from `writeReferencesToFile` to the proposed builder.
