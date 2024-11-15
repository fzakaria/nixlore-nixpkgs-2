From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: lib.{collect',flattenAttrs}
Date: Fri, 15 Nov 2024 13:38:46 +0000
Message-ID: <221608.c2478841762@nixpkgs.nixlore.dev>
In-Reply-To: <221608@nixpkgs.nixlore.dev>
References: <221608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221608#issuecomment-2478841762
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would it make sense to specify the order (pre / in / post, https://en.wikipedia.org/wiki/Tree_traversal) in the documentation?
> 
> This should be a depth-first pre-order traversal, just like the `lib.attrsets.collect`. Yes, makes perfect sense.
> 
> Should I also add docs for `lib.attrsets.collect` in a separate commit? Also, same for the infinite recursion warning.

`collect'` is not a depth first function. As soon as the value is collected it stops the recursion.
Which is better i think but should be correctly documented.
