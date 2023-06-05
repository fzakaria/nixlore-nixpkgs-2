From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 05 Jun 2023 03:28:00 +0000
Message-ID: <234651.c1575985138@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-1575985138
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename the following concepts to reduce ambigualty and avoid confusion:

*   A function that produces a derivation is now said to be a "build helper" instead of a "builder", to distinguish from the `builder` input attribute of `derivation` or the remote builders of Nix.

*   The use of a `(finalAttrs: { })`-style function instead of a plain attribute set as the input argument of another function and get the final state of an attribute from `finalAttrs` is now said to be "function-based attribute recursion" instead of "recursive attributes" to distinguish from the recursive set syntax (`rec { }`).

Keep the path to existing documentation files unchanged to avoid breaking other open PRs or staging changes.
