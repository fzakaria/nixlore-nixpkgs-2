From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jre_minimal: add basic test
Date: Wed, 28 Apr 2021 16:59:31 +0000
Message-ID: <121043.c828619492@nixpkgs.nixlore.dev>
In-Reply-To: <121043@nixpkgs.nixlore.dev>
References: <121043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121043#issuecomment-828619492
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a good starting point for testing the correctness of `jre_minimal`. And I'd be happy to merge it.
> 
> Perhaps this is the wrong place to ask, but what about its validity? I couldn't find a use for `jre_minimal`. For instance, `openapi-generator-cli` needed some xml-related module.
> 
> If we don't have a practical application for `jre_minimal`, this is still a useful smoke test for Nixpkgs' jlink glue. In that case we should make the purpose clear though.

Indeed I think it should not be used inside of nixpkgs itself, but be available for easy access to the 'jlink glue' for more "closed-world" downstream projects. I've added a test showing that off and amended it to this PR.
