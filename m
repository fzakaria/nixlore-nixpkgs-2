From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #155048 from mweinelt/python2-must-die"
Date: Thu, 03 Feb 2022 12:53:31 +0000
Message-ID: <157959.c1028959584@nixpkgs.nixlore.dev>
In-Reply-To: <157959@nixpkgs.nixlore.dev>
References: <157959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157959#issuecomment-1028959584
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No. You can’t just delete software people depend on as their daily
driver based on a skewed idea of deprecation.

Python 2 is EOL. Gtk 2 is EOL. This is not an "arbitrary milestone". It means that people stop investing their free time in keeping besaid software secure and running.

Over time, all packages need to be fixed, updated or removed. This is what other distros do as well. A lot of these packages are abandoned, unmaintained – either upstream, in nixpkgs, or both – or have a newer successor. Of course, I prefer it when packages can be fixed and don't need to be removed. I use some of these packages too.

In #157959, I tried to ping all maintainers of affected packages. I am sorry if you somehow weren't noticed in there.

I you can bring a few packages back without the old dependencies (like in #157868 for example), that would be awesome. Otherwise, we are in the fortunate situation that we can simply pin old `nixpkgs` and find the package in there.
