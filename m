From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak bloodhound
Date: Sat, 09 Apr 2022 03:32:36 +0000
Message-ID: <167957.c1093641510@nixpkgs.nixlore.dev>
In-Reply-To: <167957@nixpkgs.nixlore.dev>
References: <167957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167957#issuecomment-1093641510
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome!

Seem that a dependency, `quickcheck-arbitrary-template` is still broken (requiring a template haskell version too old). (For our default ghc version of 9.0)

This is the upstream issue: https://github.com/plow-technologies/quickcheck-arbitrary-template/issues/10
