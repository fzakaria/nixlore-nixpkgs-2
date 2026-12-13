From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyinstrument: 5.1.3 -> 5.1.4
Date: Sun, 13 Dec 2026 14:06:23 +0000
Message-ID: <594728.c7673744315@nixpkgs.nixlore.dev>
In-Reply-To: <594728@nixpkgs.nixlore.dev>
References: <594728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594728#issuecomment-7673744315
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213140623.6Yuy6eLada1Ehg2CJEspUywYvvSiuXXYnhvoQ0n-0ro@z>

59e6ec578499: glances 4.5.9 -> 5.0.0.1

nixpkgs-review failure: glances, 8 failed / 1025 passed
tests/test_restful.py, tests/test_browser_restful.py: connection refused (61234/61235)

glances 5.0.0.1 local build: 4256 passed, 488 skipped
pyinstrument is not required anymore as a glances dependency:
upstream 5.0.0.1 core deps are psutil, requests, shtab, jinja2 only;
pyinstrument appears only in the dev dependency-group and the
Makefile profiling target, with no imports in glances/ or tests/
