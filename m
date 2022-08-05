From: "agbrooks" <agbrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] python3Packages.poetry: 1.1.12 -> 1.1.14
Date: Fri, 05 Aug 2022 23:52:06 +0000
Message-ID: <181199.c1207093060@nixpkgs.nixlore.dev>
In-Reply-To: <181199@nixpkgs.nixlore.dev>
References: <181199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181199#issuecomment-1207093060
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a really valuable backport: the new version picks up a fix needed to [handle a breaking change](https://github.com/python-poetry/poetry/pull/5972) in PyPI's JSON API that can cause poetry to generate a `poetry.lock` without hashes, causing problems for `poetry2nix`.

Not being able to use 22.05's `poetry` reliably with `poetry2nix` is a nasty surprise -- this will be a welcome improvement!
