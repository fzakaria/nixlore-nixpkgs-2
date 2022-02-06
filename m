From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #155048 from mweinelt/python2-must-die"
Date: Sun, 06 Feb 2022 16:38:49 +0000
Message-ID: <157959.c1030868469@nixpkgs.nixlore.dev>
In-Reply-To: <157959@nixpkgs.nixlore.dev>
References: <157959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157959#issuecomment-1030868469
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's fairly safe to say that software still dependent on python2 in 2022 has been abandoned.

Without a warning, the maintainer of the package was unable to know they had to look at the packaging of their packages for reliance on python2. If there had been a warning/grace period for a full release, maintainers could have taken a look, and in this particular instance, fix the packaging.

Dropping python2 and python2 *actually dependent* software, I don't have an issue with. What I have an issue with is the method used.
