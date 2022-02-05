From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #155048 from mweinelt/python2-must-die"
Date: Sat, 05 Feb 2022 08:17:39 +0000
Message-ID: <157959.c1030575212@nixpkgs.nixlore.dev>
In-Reply-To: <157959@nixpkgs.nixlore.dev>
References: <157959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157959#issuecomment-1030575212
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For reference, I use lilyterm as my main terminal emulator application, and it didn’t just suddenly stop working because python2 hit an arbitrary milestone.

Python2 was originally [announced to be EOL](https://www.python.org/dev/peps/pep-0373/) in 2008, and was meant to be EOL in 2016, then extended to 2020.  14 years is a more than generous timelines for ecosystems to adjust and write python2+3 compatible code.

I think it's fairly safe to say that software still dependent on python2 in 2022 has been abandoned.
