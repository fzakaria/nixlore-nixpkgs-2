From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hydrus: 488d -> 491
Date: Fri, 15 Jul 2022 17:42:14 +0000
Message-ID: <178644.c1185762638@nixpkgs.nixlore.dev>
In-Reply-To: <178644@nixpkgs.nixlore.dev>
References: <178644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178644#issuecomment-1185762638
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hydrus gets backported mainly due to it not supporting client upgrades over more than a few weeks of (weekly rolling) upgrades. Half a year is too long of a time between upgrades.

One of the main selling points of hydrus is also the PTR, a hosted service which gets upgraded along with these main releases and sometimes there are breaking changes making older clients unable to connect.

I usually have a snippet explaining this in these update PRs but seems I've forgot it this time
