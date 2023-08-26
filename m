From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 116.0.5845.96 -> 116.0.5845.110
Date: Sat, 26 Aug 2023 00:36:51 +0000
Message-ID: <251400.r1596636436@nixpkgs.nixlore.dev>
In-Reply-To: <251400@nixpkgs.nixlore.dev>
References: <251400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251400#pullrequestreview-1596636436
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 251400` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sitespeed-io

  15 packages built:

- chromium
- chromium.sandbox
- fast-cli
- google-chrome
- mermaid-filter
- netflix
- playwright-test
- puppeteer-cli
- python310Packages.pytest-playwright
- python310Packages.pytest-playwright.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- sharedown
- vhs
- wayback

---

`sitespeed-io` fails due to `python3.10-pyssim-0.6` not building, which is unrelated to this bump.
See https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python310Packages.pyssim.x86_64-linux and https://hydra.nixos.org/build/230653960

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
