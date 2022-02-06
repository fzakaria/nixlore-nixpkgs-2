From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #155048 from mweinelt/python2-must-die"
Date: Sun, 06 Feb 2022 19:30:29 +0000
Message-ID: <157959.c1030898231@nixpkgs.nixlore.dev>
In-Reply-To: <157959@nixpkgs.nixlore.dev>
References: <157959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157959#issuecomment-1030898231
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A proper deprecation scheme would warn *users* too. I misspoke when I said maintainers.

We know that in Nixpkgs, a lot of packages are co-maintained by non-maintainer users.

With a warning period that is done through the evaluation, users like me, and I suppose @Profpatsch, would have had a heads-up to look at the issue.

> I have tried to compile lilyterm without python2 dependency. Nonetheless, It is not working (because GTK2 dependency).
> "Still working" does not apply here.

The “**still working**” here means that before the removal, the existing package was working just fine. Removing a package that is obviously broken already is (imo) different than removing one that is currently still working.
