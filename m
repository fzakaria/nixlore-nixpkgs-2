From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Thu, 07 Oct 2021 13:14:56 +0000
Message-ID: <140701.c937781466@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#issuecomment-937781466
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like this personally. I'm running a nixpkgs-review just to confirm all is good.
This is looking like a really good short term solution to our problem of code generation.

This is obviously outside the scope of this PR, but there are 2 yarn.lock parsers in pure nix.
One in the [yarn2nix fork of iohk](https://github.com/input-output-hk/yarn2nix/blob/master/lib.nix#L62) and I made one as well [based on parser combinators](https://github.com/nprindle/nix-parsec/pull/3/files#diff-4482cda2c90a150cc8c861febfe144a210099bc257fc0165b6c3957b21b32504).

I think in the future we can think about doing that parsing of the lock in nix. I'm just starting the conversation here to see how people feel about that.
