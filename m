From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.flake8-future-import: fix build
Date: Mon, 08 Nov 2021 07:40:52 +0000
Message-ID: <144650.c962886178@nixpkgs.nixlore.dev>
In-Reply-To: <144650@nixpkgs.nixlore.dev>
References: <144650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144650#issuecomment-962886178
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > re-targeted to staging, should be backported after branch-off
> 
> If it's fixing regressions which already exist, they should be merged.
> 
> The "breaking changes to staging" block is to prevent new regressions from entering

It's an un-breaking PR, but as it includes a bump of `python3.flake8` we have quite a number of rebuilds.

Let the @NixOS/nixos-release-managers decide where they prefer this PR. Feel free to re-target as required before merging.
