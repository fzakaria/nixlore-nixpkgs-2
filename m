From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09] kdeApplications: Use latest qt515 by default
Date: Wed, 04 Nov 2020 11:42:31 +0000
Message-ID: <102347.c721683602@nixpkgs.nixlore.dev>
In-Reply-To: <102347@nixpkgs.nixlore.dev>
References: <102347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102347#issuecomment-721683602
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC, there was already 5.12 and 5.14 likely to be present, or did you mean 5.15 in addition to this?

There should only have been Qt 5.14 if you install the KDE PIM suite, which is unavoidable because KDE PIM depends on the newer Qt. The desktop alone only depended on Qt 5.12, but now it depends on both Qt 5.12 and Qt 5.15.

> It's better to have more qt versions in the closure then broken packages.

I strongly disagree. If a maintainer is bothered that their package is broken, they should fix the package. If they don't fix the package, then the package is de facto unmaintained, and we hope a user will step up to help maintain it. Either way, there is a strong signal: a broken package. This pull request replaces a strong signal with a weak one: closure size creep.
