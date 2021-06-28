From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-21.05] tdesktop: 2.7.5 -> 2.8.0 -> 2.8.1 -> 2.8.3 -> 2.8.4 -> 2.8.11
Date: Mon, 28 Jun 2021 10:27:17 +0000
Message-ID: <128484.c869568290@nixpkgs.nixlore.dev>
In-Reply-To: <128484@nixpkgs.nixlore.dev>
References: <128484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128484#issuecomment-869568290
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drupol as I noted in [#128219 (comment)](https://github.com/NixOS/nixpkgs/pull/128219#issuecomment-869049653) I still don't see a reason to backport this so we should document this (see also https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#backporting-changes: "4. When the reason to backport is not obvious from the original commit message, use git cherry-pick -xe and add a reason.").

The sole reason why I'm backporting this is just to have Telegram 2.8.1 for `release-21.05`. I haven't backported any other changes (https://github.com/NixOS/nixpkgs/commit/e9e5f5f84dedea81605e493ea6cec41275a9a8fd).

> Our criteria are pretty lax (https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes) but usually we only backport security updates and patch releases.

Yep, I saw this yesterday. Apparently, bumping/updating packages is part of the criteria for backport, so, I don't see why this would not be allowed now. Or I misunderstand something?

> PS: [0d509d3](https://github.com/NixOS/nixpkgs/commit/0d509d366d4fc692a9dc81366445e29da81202e6) was part of #128219 and not "directly committed to master without PR". I don't mind but just as a FYI ;)

Oops, you're right, please accept my apologies for that! I will fix the description and remove the irrelevant part.
