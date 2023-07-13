From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.caldav: move tzlocal and pytz to propagatedBuildInputs
Date: Thu, 13 Jul 2023 12:45:27 +0000
Message-ID: <243229.r1528358013@nixpkgs.nixlore.dev>
In-Reply-To: <243229@nixpkgs.nixlore.dev>
References: <243229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243229#pullrequestreview-1528358013
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> As they are part of install_requires

~No they are not: https://github.com/python-caldav/caldav/blob/v1.2.1/setup.py#L82-L88~
I was wrong. They are in `extra_packages` even though they should probably be removed from there since https://github.com/collective/icalendar/issues/333 was merged. See also https://github.com/python-caldav/caldav/issues/231.
