From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cryptonite: fix compilation with avx
Date: Wed, 20 Sep 2023 16:29:49 +0000
Message-ID: <204239.c1728076278@nixpkgs.nixlore.dev>
In-Reply-To: <204239@nixpkgs.nixlore.dev>
References: <204239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204239#issuecomment-1728076278
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are we doing now that the repository is archived for a crypto those security relevant package?

It probably makes sense to replace cryptonite with [crypton](https://github.com/kazu-yamamoto/crypton), which is a fork that appears to be maintained:

https://old.reddit.com/r/haskell/comments/14245q8/crypton_is_forked_from_cryptonite_with_the/jn36k6s/

Although crypton probably still has the same issue as cryptonite, so I guess a new issue should be filed.
