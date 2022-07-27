From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.levenshtein: disable tests and unbreak
Date: Wed, 27 Jul 2022 23:22:56 +0000
Message-ID: <183151.c1197481345@nixpkgs.nixlore.dev>
In-Reply-To: <183151@nixpkgs.nixlore.dev>
References: <183151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183151#issuecomment-1197481345
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since a new version with the fix was released, I think the change will actually be simpler, we just need to remove the broken flag the next time we update the haskell package set. We can keep this PR open to remind us for now.
