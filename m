From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlaplus18: init at 1.8.0
Date: Sat, 01 Jul 2023 08:11:56 +0000
Message-ID: <185499.c1615649211@nixpkgs.nixlore.dev>
In-Reply-To: <185499@nixpkgs.nixlore.dev>
References: <185499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185499#issuecomment-1615649211
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Janik-Haag I tested it out, and everything works! I made one small change: I ported across the changes from https://github.com/NixOS/nixpkgs/pull/231149 to test it on my darwin-aarch64 machine instead of digging out another computer. Those changes have already been merged to master on the main package, so they shouldn't be controversial here.

Thank's lgtm

> I also looked around for a way to fetch the release artifact from a specific commit so we could avoid the release overwriting problem, but didn't find one. Unfortunately, the package will likely break if upstream continues overwriting the artifacts.

You could use the fetchFromGitHub wrapper which in this case is usually preferred and build it from source, but you don't have to. I personally find it better to use the tag instead of a rev and from my experience upstream doesn't do re-releases to often and it's more the exception.  

> My apologies for the delay in testing this out. It's been a long week.

No worries ^^
