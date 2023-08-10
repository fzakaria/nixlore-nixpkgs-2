From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [wip] create maintainers/categories-set.nix
Date: Thu, 10 Aug 2023 11:47:47 +0000
Message-ID: <230439.c1673069102@nixpkgs.nixlore.dev>
In-Reply-To: <230439@nixpkgs.nixlore.dev>
References: <230439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230439#issuecomment-1673069102
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it works fine as an example, but it feels a bit weird to add specifically «assembler» and not «compiler»

Well, the idea is that `meta.categories` allows to be more specific when compared with filesystem classification. 
`xa` is an assembler, not a compiler. 

OK, assemblers are compilers in a broader sense; however, this would be a case for `relatedCategories` (in the example, `development`).

Also, it shows the basic ideas of the data structure.
