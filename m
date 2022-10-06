From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/debug: throw functions that have been deprecated since 2018
Date: Thu, 06 Oct 2022 22:01:58 +0000
Message-ID: <194780.c1270743609@nixpkgs.nixlore.dev>
In-Reply-To: <194780@nixpkgs.nixlore.dev>
References: <194780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194780#issuecomment-1270743609
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To deprecate something, it first needs an explanatory warning in one release, an explanatory error in another, and then it can be removed in a further release down the line.
> 
> This means for functions without a warning you should add one and for ones with a warning you should make it an error instead.

i've added throws and `FILL IN`'s for functions which i don't know how they were used and don't know the replacement
