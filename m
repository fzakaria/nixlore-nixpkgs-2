From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.05] chromium,ungoogled-chromium,chromedriver: 117.0.5938.92/132 -> 117.0.5938.149
Date: Sat, 07 Oct 2023 22:28:26 +0000
Message-ID: <259570.r1663116755@nixpkgs.nixlore.dev>
In-Reply-To: <259570@nixpkgs.nixlore.dev>
References: <259570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259570#pullrequestreview-1663116755
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 259570` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
/nix/store/fzdbp4c1cly19rpg7ix2qqbxv9nfhxs0-vm-test-run-chromium-ungoogled
/nix/store/060s4cfdmmspjllvfcpzghmrwvijgvck-vm-test-run-chromium-stable
```

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
