From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pydantic-core: init at 2.1.3
Date: Sun, 16 Jul 2023 18:05:14 +0000
Message-ID: <242543.c1637153496@nixpkgs.nixlore.dev>
In-Reply-To: <242543@nixpkgs.nixlore.dev>
References: <242543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242543#issuecomment-1637153496
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:hourglass:

outdated
I'm currently plowing through 1823 rebuilds (via `nixpkgs-review`) on my machine and will need to supply (as of now) at least 2 fixes to `maturinBuildHook`-affected packages with (what appears to be) new failures. If you happen to review, please keep this (still) long running local work in mind.

`pydantic-cored` itself, however, succeeds with the current config. Maybe as a reviewer with a little more python expertise, you may want to have a look at the disabled `test_recursive`. I wasn't able to discern and I've tested it against https://github.com/NixOS/nixpkgs/pull/243715, too (i.e. with non-relaxed `typing-extensions`). But even under that premise, `test_recursive` still fails.

Depends on (fix) https://github.com/NixOS/nixpkgs/pull/243859 targeting `staging`.
