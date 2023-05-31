From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Wed, 31 May 2023 19:12:52 +0000
Message-ID: <176950.r1453966893@nixpkgs.nixlore.dev>
In-Reply-To: <176950@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#pullrequestreview-1453966893
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't _validated_ the solution, but I'm inclined to merge this as it is well tested and lgtm.
I'd recommend eval-time fetching, but both solutions have their own merit; this one is faster for package sources, whereas the `builtins.fetch*` is faster for expressions and is a bit easier to set up.
Coming to think of it, it would be great to document the trade-off.
