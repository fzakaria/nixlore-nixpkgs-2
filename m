From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-team: init at 1.7.0
Date: Wed, 23 Mar 2022 12:00:42 +0000
Message-ID: <164372.c1076295083@nixpkgs.nixlore.dev>
In-Reply-To: <164372@nixpkgs.nixlore.dev>
References: <164372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164372#issuecomment-1076295083
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Test failure on `x86_64-darwin`?
> 
> @ofborg build git-team

The tests are successful under my x86_64-darwin machine. 
I can't reproduce ofborgs results.
Feels like a false positive. I'm already using the pkg under darwin for a few days and it works as expected.

Gonna check back with the maintainer of git-team, but I'd call for merging at this point.
If it really is an issue - I'd rather address this in a new PR. 
@zowoq
