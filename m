From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Wed, 06 Oct 2021 11:26:38 +0000
Message-ID: <140627.c936044676@nixpkgs.nixlore.dev>
In-Reply-To: <140627@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#issuecomment-936044676
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I was packaging the new dependencies and got blocked by what looks (possibly) like a `mypy` bug (it wasn't finding the type hint files even though they were installed, might only be searching the first folder in `$PYTHONPATH` or such)

Is there any upstream report? `pyEnv` workaround worked for `hydra-check`.

> but @SuperSandro2000 closed the PR where I was doing that >_>'

Realize we are just trying to sort things out. If you have a better understanding of the situation, just convey it, and we will do our best to understand and integrate the necessary changes. If your PR had anything not included here just point out what it is and we'll fix it. Your contribution here is appreciated and welcomed.
