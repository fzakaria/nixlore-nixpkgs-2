From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: keychain on 23.11 unstable
Date: Fri, 28 Jul 2023 21:32:38 +0000
Message-ID: <245950.c1656355270@nixpkgs.nixlore.dev>
In-Reply-To: <245950@nixpkgs.nixlore.dev>
References: <245950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245950#issuecomment-1656355270
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solution: Building a new derivation with both user and system nix-channels set to nixos-unstable and keychain included in systempackages works, think I just had my nix-channels configured incorrectly.
