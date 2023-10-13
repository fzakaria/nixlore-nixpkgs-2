From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.05] chromium,ungoogled-chromium,chromedriver: 117.0.5938.149 -> 118.0.5993.70
Date: Fri, 13 Oct 2023 22:52:13 +0000
Message-ID: <260911.r1677498159@nixpkgs.nixlore.dev>
In-Reply-To: <260911@nixpkgs.nixlore.dev>
References: <260911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260911#pullrequestreview-1677498159
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 260911` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built:

- chromedriver
- chromium
- chromium.sandbox
- fast-cli
- google-chrome
- netflix
- playwright-test
- puppeteer-cli
- python310Packages.pytest-playwright
- python310Packages.pytest-playwright.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- reveal-md
- selendroid
- selenium-server-standalone
- sharedown
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- wayback

---
```
❯ nix-build -A ungoogled -A stable nixos/tests/chromium.nix 
/nix/store/q759jdrpbh53ah5da9pb21m964ha69ii-vm-test-run-chromium-ungoogled
/nix/store/l9bxyvsjhyfk6f8wp1jbsla57cxlx3n6-vm-test-run-chromium-stable
```

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
