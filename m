From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testVersion: move from trivial-builders.nix
Date: Wed, 20 Apr 2022 17:07:24 +0000
Message-ID: <169449.c1104193483@nixpkgs.nixlore.dev>
In-Reply-To: <169449@nixpkgs.nixlore.dev>
References: <169449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169449#issuecomment-1104193483
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Main commit lacks a motivation. What is behind this? A new structure? Should we get docs for these in the manual?

motivation added, getting docs either needs a update to nixdoc or moving the docs to somewhere in `./doc/builders/special/` where `invalidateFetcherByDrvHash.section.md` is located  https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-invalidateFetcherByDrvHash

EDIT: moving the docs now..
