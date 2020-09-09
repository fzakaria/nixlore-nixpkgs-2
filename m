From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] csvkit: fix build
Date: Wed, 09 Sep 2020 19:38:25 +0000
Message-ID: <97517.c689774590@nixpkgs.nixlore.dev>
In-Reply-To: <97517@nixpkgs.nixlore.dev>
References: <97517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97517#issuecomment-689774590
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sorry, I saw the other first, I think a fix already went it

I saw the merge conflicts, and hence the changes performed by @zookatron at https://github.com/NixOS/nixpkgs/commit/32c9ee2cfc18cf9d798011b3822c176a2ce819d9 . TBH, I think my changes are better. I rebased it all upon the current master. All of the packages used in my version are of their latest versions, and there are no overrides at all used. An upstream PR was fetched so all tests should pass, plus a version bump.

> for the commit message, please have it adhere to CONTRIBUTing:

I do adhere to it. The PR includes 4 commits each dealing with a different package and the PR title is just the name of the branch.
