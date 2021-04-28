From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jre_minimal: add basic test
Date: Wed, 28 Apr 2021 16:09:07 +0000
Message-ID: <121043.r647260104@nixpkgs.nixlore.dev>
In-Reply-To: <121043@nixpkgs.nixlore.dev>
References: <121043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121043#pullrequestreview-647260104
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a good starting point for testing the correctness of `jre_minimal`. And I'd be happy to merge it.

Perhaps this is the wrong place to ask, but what about its validity? I couldn't find a use for `jre_minimal`. For instance, `openapi-generator-cli` needed some xml-related module.

If we don't have a practical application for `jre_minimal`, this is still a useful smoke test for Nixpkgs' jlink glue. In that case we should make the purpose clear though.
