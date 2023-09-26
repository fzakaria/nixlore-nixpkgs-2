From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.05] chromium,ungoogled-chromium,chromedriver: 117.0.5938.88 -> 117.0.5938.92
Date: Tue, 26 Sep 2023 11:23:31 +0000
Message-ID: <257277.r1644017637@nixpkgs.nixlore.dev>
In-Reply-To: <257277@nixpkgs.nixlore.dev>
References: <257277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257277#pullrequestreview-1644017637
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 257277` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
❯ nix-build nixos/tests/chromium.nix -A ungoogled -A stable
/nix/store/aa8f53q7biizgyrj12dwwdpd5f5ikr8q-vm-test-run-chromium-ungoogled
/nix/store/rggnyxiknwak05p00lxbr11jql9cgkkq-vm-test-run-chromium-stable
```

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
