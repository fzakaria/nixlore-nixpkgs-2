From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vendored crates with known vulnerabilities in Rust packages
Date: Wed, 13 Oct 2021 08:09:11 +0000
Message-ID: <141368.c942041572@nixpkgs.nixlore.dev>
In-Reply-To: <141368@nixpkgs.nixlore.dev>
References: <141368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141368#issuecomment-942041572
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this @sternenseemann 
Would it be possible to get this as separate issues and pinging maintainers going forward like the vulnerability roundup?

If I wasn't keeping a regular eye on the matrix security channel I wouldn't have spotted this, so it'd have the benefit of notifying maintainers without the issue of pinging everyone and having everyone commenting updates in the same issue

Working on getting agate updated upstream (if it takes more than a couple days to be merged and released I guess I'll patch it in). There's a new release of deno so I'll check that's resolved it. I'll also check bat.

Edit: deno vulns are resolved by #141433
