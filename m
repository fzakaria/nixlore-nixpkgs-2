From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #155048 from mweinelt/python2-must-die"
Date: Sun, 06 Feb 2022 16:37:54 +0000
Message-ID: <157959.c1030868300@nixpkgs.nixlore.dev>
In-Reply-To: <157959@nixpkgs.nixlore.dev>
References: <157959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157959#issuecomment-1030868300
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't nixpkgs unstable the place where we should be able to deprecate/remove things?
>
> People who prefer to have some grace period can always stick to the stable channels, and read release notes before upgrading to a new release.

Announcements prior to removal should be made, in a way that gives **unstable users** time to act. The lack of procedure for correctly handling deprecation is the root cause of the issue. This is not like moving an attribute somewhere else, this is removing a **still working** package, which users may depend on.

It isn't fair to say that in unstable everything goes. Or else we might as well randomize attribute names every few weeks to keep users on their toes.
