From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mocket: 3.9.3 -> 3.9.4
Date: Thu, 03 Dec 2020 00:11:59 +0000
Message-ID: <105738.c737572865@nixpkgs.nixlore.dev>
In-Reply-To: <105738@nixpkgs.nixlore.dev>
References: <105738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105738#issuecomment-737572865
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105738` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python39Packages.geoip2
- python39Packages.sopel

  7 packages built:

- python37Packages.geoip2
- python37Packages.mocket
- python37Packages.sopel
- python38Packages.geoip2
- python38Packages.mocket
- python38Packages.sopel
- python39Packages.mocket

- `python39Packages.geoip2` and `python39Packages.sopel` both fail due to a failing test in `python39Packages.fixtures`: https://github.com/testing-cabal/fixtures/issues/44
