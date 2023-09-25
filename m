From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `lib.lists.foldl'`: Make stricter, tests and docs
Date: Mon, 25 Sep 2023 20:52:28 +0000
Message-ID: <256544.c1734446483@nixpkgs.nixlore.dev>
In-Reply-To: <256544@nixpkgs.nixlore.dev>
References: <256544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256544#issuecomment-1734446483
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my suggestions I'm using two academic terms (denotational vs operational semantics) that could be considered to make the text slightly less accessible to newcomers. However, I believe they can still infer the meaning from context, and having the terms, we give them an opportunity to better understand the functional programming context. `foldl'` exists precisely for "advanced" reasons, which aligns with these two terms.
> (Not sure that I should be explaining myself in this regard, as I feel this should be normal, but now I already wrote it so here ya go)

While I did learn about denotational vs operational semantics in university, I had to refresh my memory of it. I really don't think this is necessary in any way, even for advanced users. However, I now added `(denotational)` in parenthesis.
