From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhall-json: fix to work with newer tasty
Date: Sun, 10 Jan 2021 22:31:54 +0000
Message-ID: <108765.c757555576@nixpkgs.nixlore.dev>
In-Reply-To: <108765@nixpkgs.nixlore.dev>
References: <108765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108765#issuecomment-757555576
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  However, I don't understand how dhall-json could even be in stackage if it has a dependency that is not in stackage: tasty-silver.

@cdepillabout We disable the `dhall-json` test suite (cf. https://github.com/commercialhaskell/stackage/blob/397581eaff122a14810066429d3660fda96cbd65/build-constraints.yaml#L5364), which means that any dependencies that it would pull in are elided entirely.
