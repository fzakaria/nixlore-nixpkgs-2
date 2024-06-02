From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Sun, 02 Jun 2024 12:40:26 +0000
Message-ID: <248547.c2143833692@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-2143833692
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to fix conflicts.

I also left  `pkgsGlibcLdFallback` of the previous iteration on top of https://github.com/oxij/nixpkgs/commits/glibc/ld-fallback-v5/ so that this would be a complete noop by default again.

Since people appear to cherry-picking these commits to their own branches, maybe consider just merging this? It is, after all, completely optional and does nothing by default.
