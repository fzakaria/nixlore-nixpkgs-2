From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.pytest-testmon: 1.0.2 -> 1.0.3"
Date: Mon, 23 Nov 2020 12:08:18 +0000
Message-ID: <103958.c732122180@nixpkgs.nixlore.dev>
In-Reply-To: <103958@nixpkgs.nixlore.dev>
References: <103958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103958#issuecomment-732122180
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's likely the version update will occur again soon.

Yeah, I think we've gone back-and-forth on this one before...

> A potentially better fix here would be to fetch the sources from GitHub, so they match with the tests.

The sources on github do not contain tests at all. I guess that would sidestep the issue, yeah :). (see https://github.com/tarpas/pytest-testmon/issues/158)
