From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] hugo: 0.85.0 -> 0.86.0
Date: Sun, 25 Jul 2021 11:11:10 +0000
Message-ID: <131322.c886185819@nixpkgs.nixlore.dev>
In-Reply-To: <131322@nixpkgs.nixlore.dev>
References: <131322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131322#issuecomment-886185819
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A user that wants the latest version of hugo, but stable everything else can use an overlay. On the other hand, what is a user to do if they use hugo as part of a complex pipeline and they depend on its stable behaviour? The only choice you're giving them now is to stop updating and then they don't even get any security fixes.

To broaden _your_ reasoning, there's no point in having a stable release at all if it just contains the same versions of everything in unstable. And, in wanting to use the stable branch as a base for your new hugo, you're rather relying on other package maintainers _not_ backporting random bumps - because then it would just be the same as using unstable. So it's a bit of a "one rule for them, another for me" situation.

Stable backports should really be for security updates or important bugfixes.
