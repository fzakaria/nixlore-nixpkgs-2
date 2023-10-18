From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 18 Oct 2023 23:53:54 +0000
Message-ID: <234651.c1769626850@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-1769626850
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Overriding up to `mkDerivation` is tested in `pkgs/test/overriding.nix`. This function is not language specific, so it could be tested there too.

Thank you @roberth for telling me where to write the tests!

It came to me that that `.override` after `.overridePythonAttrs` is already broken *before* this PR. @FRidh Is this a known issue?

Here's the tests I added:

https://github.com/NixOS/nixpkgs/compare/master...ShamrockLee:nixpkgs:test-overriding-python-commutative?expand=1
