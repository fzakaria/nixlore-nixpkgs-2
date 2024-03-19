From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Tue, 19 Mar 2024 08:33:26 +0000
Message-ID: <178717.rc1529933763@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1529828521@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1529828521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1529933763
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/writeClosure-union.nix b/pkgs/build-support/trivial-builders/test/writeClosure-union.nix

`tests.trivial-builders.references` currently evaluates to `{ }` on non-Linux to make OfBorg build always green. We don't have to wait for it.

BTW, #273183 provides non-Linux developers with utilities to run and inspect the tests, while keeping the CI green.
