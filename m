From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium,ungoogled-chromium,chromedriver: 117.0.5938.92/132 -> 117.0.5938.149
Date: Sat, 07 Oct 2023 12:03:14 +0000
Message-ID: <259169.r1663046423@nixpkgs.nixlore.dev>
In-Reply-To: <259169@nixpkgs.nixlore.dev>
References: <259169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259169#pullrequestreview-1663046423
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 259169` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sharedown

  21 packages built:

- chromedriver
- chromium
- chromium.sandbox
- fast-cli
- google-chrome
- mermaid-cli
- mermaid-filter
- netflix
- playwright-test
- puppeteer-cli
- python310Packages.pytest-playwright
- python310Packages.pytest-playwright.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- selendroid
- selenium-server-standalone
- sitespeed-io
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---

`sharedown` is still failing, just like last time.
see https://github.com/NixOS/nixpkgs/pull/257886#pullrequestreview-1650697416

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
