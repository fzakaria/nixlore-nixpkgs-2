From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] listFilesRecursive: use local function for recursion
Date: Sun, 16 Oct 2022 17:30:59 +0000
Message-ID: <195837.c1280015782@nixpkgs.nixlore.dev>
In-Reply-To: <195837@nixpkgs.nixlore.dev>
References: <195837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195837#issuecomment-1280015782
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lazy-trees may give some constraints that - even if the code works - may cause a lazy tree to be overfetched.

ELI5 please : /

or was that a rephrase of the "compare paths" issue?

> #112083

> `normalizedPathString = pathLike: toString (/. + pathLike);`

nice!

> How about `splitStorePath`

i would add all 3 variants: dirname, basename, splitpath.
so users can optimize for their use case

edit:

> "It is better to have 100 functions operate on one data structure
> than 10 functions on 10 data structures."
> -- Perlis's epigram ([via](https://news.ycombinator.com/item?id=26884231))
