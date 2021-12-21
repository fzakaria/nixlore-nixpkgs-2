From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.fonttools: avoid deprecation warnings from fontTools.misc.py23
Date: Tue, 21 Dec 2021 10:15:55 +0000
Message-ID: <151415.c998650335@nixpkgs.nixlore.dev>
In-Reply-To: <151415@nixpkgs.nixlore.dev>
References: <151415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151415#issuecomment-998650335
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is affecting Sage tests on staging-next, see below.

How many tests are affected? In principle I think it'd be enough to disable the offending ones for now (maybe with a guard on the fonttools version), since it's just a warning. Would be annoying if the test suite ceases to be meaningful though.

Backporting the patch seems like a good option if that would be the case, but obviously requires more time to properly review.
