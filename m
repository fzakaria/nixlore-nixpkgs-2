From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.3.1 -> 3.4.0
Date: Sat, 12 Mar 2022 21:28:49 +0000
Message-ID: <163886.c1065965721@nixpkgs.nixlore.dev>
In-Reply-To: <163886@nixpkgs.nixlore.dev>
References: <163886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163886#issuecomment-1065965721
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once this makes it into unstable, anybody who uses fish on aarch64-linux will be unable to update their system.

I'm going to revert (https://github.com/NixOS/nixpkgs/pull/163904) and we should see if upstream has any ideas why these tests might be failing (and why there are different tests failing, too).

I'd also appreciate if you would wait a little longer for maintainer approvals, if possible. As the sole maintainer of this package, I was looking into the problem, but also left a comment stating that something was broken.
