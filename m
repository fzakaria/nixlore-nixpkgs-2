From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python310Packages.cleo: 1.0.0a5 -> 2.0.1
Date: Mon, 28 Nov 2022 13:22:14 +0000
Message-ID: <203396.r1195800328@nixpkgs.nixlore.dev>
In-Reply-To: <203396@nixpkgs.nixlore.dev>
References: <203396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203396#pullrequestreview-1195800328
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure we can merge this yet, it breaks Poetry because the released version expects to have cleo >=1.0.0a5 and < 2.0.0. There is an unreleased upstream change for that https://github.com/python-poetry/poetry/commit/14b7f1ee0503533d1099684700716ddcdbcdaad7

This is likely to cause a bunch of issues for Poetry/`poetry2nix` users.
Maybe we could pull in the patch directly for the time being? https://github.com/python-poetry/cleo/pull/285
