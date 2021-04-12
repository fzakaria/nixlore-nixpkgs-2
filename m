From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.13.7 -> 1.14.0
Date: Mon, 12 Apr 2021 15:17:08 +0000
Message-ID: <119127.r633664723@nixpkgs.nixlore.dev>
In-Reply-To: <119127@nixpkgs.nixlore.dev>
References: <119127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119127#pullrequestreview-633664723
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I read through the changelog and this LGTM :+1: 

I think we need to backport this, but continue to suggest that upstream should mention this isn't "stable" software and shouldn't be treated as such (ie. don't expect constant backports of security fixes, be prepared to continually update). We should likely mention this in the module system or something... The (not very good) alternative would be to suggest people stick to nixpkgs unstable for this package.

In conclusion I support backporting this ASAP.

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
