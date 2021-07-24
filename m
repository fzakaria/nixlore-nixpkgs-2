From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 14.0.5 -> 14.1.0
Date: Sat, 24 Jul 2021 23:27:35 +0000
Message-ID: <131017.c886123143@nixpkgs.nixlore.dev>
In-Reply-To: <131017@nixpkgs.nixlore.dev>
References: <131017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131017#issuecomment-886123143
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is, what you might consider to be a leaf package might not be a leaf package to a user. And users who have needs for stability (i.e. you won't have things randomly break on monday morning) and don't get it from the "stable" branch will simply stop updating at completely. And then they don't even get security updates.

I'm not _even_ suggesting here that you maintain a security-backported branch for stable - I'm just suggesting that you don't bump stable _unless_ you actually have a declared vulnerability. And who knows, if you manage to make it 6 months without a security issue, users get that stability as a bonus.
