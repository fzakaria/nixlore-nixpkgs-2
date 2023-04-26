From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.watchdog: 2.3.0 -> 2.3.1
Date: Wed, 26 Apr 2023 14:01:18 +0000
Message-ID: <226730.c1523475332@nixpkgs.nixlore.dev>
In-Reply-To: <226730@nixpkgs.nixlore.dev>
References: <226730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226730#issuecomment-1523475332
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at [gorakhargosh/watchdog@`master`/changelog.rst#300](https://github.com/gorakhargosh/watchdog/blob/master/changelog.rst?rgh-link-date=2023-04-18T03%3A06%3A03Z#300) I don't see too much to be concerned about. Largely just code quality changes and dropping Python 3.6. I would suggest #225406 be merged instead.

Yeah, but projects will have pins that say `<3`, which will ripple through the package set, and I'm not in a position to resolve these right now.
