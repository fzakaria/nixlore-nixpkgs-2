From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: move NIX_CFLAGS_COMPILE to the env attrset
Date: Thu, 23 Feb 2023 15:59:55 +0000
Message-ID: <217206.c1442029860@nixpkgs.nixlore.dev>
In-Reply-To: <217206@nixpkgs.nixlore.dev>
References: <217206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217206#issuecomment-1442029860
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They should be changed to use overrideAttrs https://nixos.org/manual/nixpkgs/stable/#sec-pkg-overrideDerivation

> Do not use this function in Nixpkgs as it evaluates a Derivation before modifying it, which breaks package abstraction and removes error-checking of function arguments

i can do it, should be a simple replacement
