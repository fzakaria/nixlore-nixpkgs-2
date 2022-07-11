From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nfc: 0.1.0 -> 0.1.1
Date: Mon, 11 Jul 2022 09:17:21 +0000
Message-ID: <181039.r1034033679@nixpkgs.nixlore.dev>
In-Reply-To: <181039@nixpkgs.nixlore.dev>
References: <181039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181039#pullrequestreview-1034033679
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We follow Stackage LTS and stick to the version constraints provided by it usually. Otherwise we can use the latest from hackage attribute that hackage2nix generates (when our hackage snapshot actually contains the package).

In this case, Stackage LTS will likely contain the new nfc version in the next snapshot, so I want to ask you to just wait until then and rebase your change on that state, so there's less friction.
