From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-21.05] tdesktop: 2.7.5 -> 2.8.0 -> 2.8.1 -> 2.8.3 -> 2.8.4 -> 2.8.11
Date: Mon, 28 Jun 2021 10:39:07 +0000
Message-ID: <128484.c869574946@nixpkgs.nixlore.dev>
In-Reply-To: <128484@nixpkgs.nixlore.dev>
References: <128484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128484#issuecomment-869574946
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The sole reason why I'm backporting this is just to have Telegram 2.8.1 for release-21.05.

We normally don't backport for that reason (at least AFAIK; it defies the point of a stable release a bit). I'll leave this up to other Nixpkgs maintainers (feel free to merge if you want) that are more experienced with that (I usually only backport security fixes and important fixes).

> Apparently, bumping/updating packages is part of the criteria for backport, so, I don't see why this would not be allowed now.

Yes, it's certainly allowed. However, AFAIK we try to avoid bumping/updating packages without a good reason.
@NixOS/backports what do you think of this?

> Oops, you're right, please accept my apologies for that!

No problem, it was just a FYI ;)
