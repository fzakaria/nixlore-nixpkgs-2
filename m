From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] hugo: 0.85.0 -> 0.86.0
Date: Sun, 25 Jul 2021 17:09:01 +0000
Message-ID: <131322.c886231274@nixpkgs.nixlore.dev>
In-Reply-To: <131322@nixpkgs.nixlore.dev>
References: <131322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131322#issuecomment-886231274
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A user that wants the latest version of hugo, but stable everything else can use an overlay. On the other hand, what is a user to do if they use hugo as part of a complex pipeline and they depend on its stable behaviour? The only choice you're giving them now is to stop updating and then they don't even get any security fixes.

Ok good. I don't understand however why the only choice I give is to make them stop updating. Just for my information, could you pease elaborate?
 
> To broaden _your_ reasoning, there's no point in having a stable release at all if it just contains the same versions of everything in unstable. And, in wanting to use the stable branch as a base for your new hugo, you're rather relying on other package maintainers _not_ backporting random bumps - because then it would just be the same as using unstable. So it's a bit of a "one rule for them, another for me" situation.

That's true.

I'm a newcomer with Nixos, and I'm still having trouble seeing why it would not be possible when you see how easy it is to backport something.

> Stable backports should really be for security updates or important bugfixes.

That is also very difficult to set the limit. For me providing updates for software like Hugo, Telegram, Codium, Signal... even a minor version bump, should be backported.

Anyway, I'm here to learn, and I think that there is a inconsistency with what you're saying and what's written here: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes and this is also why I submit those backports.
