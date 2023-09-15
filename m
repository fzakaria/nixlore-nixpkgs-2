From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prefetch-npm-deps: detect and error out when generating an empty cache
Date: Fri, 15 Sep 2023 00:39:35 +0000
Message-ID: <243458.c1720329100@nixpkgs.nixlore.dev>
In-Reply-To: <243458@nixpkgs.nixlore.dev>
References: <243458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243458#issuecomment-1720329100
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That push was a super minor change to ensure complete compatibility

(I had a concern that if git deps with install scripts and a lockfile but no actually defined deps/devdeps would be failed by this change whereas they wouldn't have before. This change should now be 100% backwards compatible since as mentioned, having an empty cache from the initial lockfile would error out before this change anyway)
