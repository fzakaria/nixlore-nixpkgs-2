From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: 104.0.5112.101 -> 105.0.5195.52
Date: Fri, 02 Sep 2022 21:38:07 +0000
Message-ID: <189033.c1235915799@nixpkgs.nixlore.dev>
In-Reply-To: <189033@nixpkgs.nixlore.dev>
References: <189033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189033#issuecomment-1235915799
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay, it worked \o/:
```
/nix/store/rr6iki6nxwxmzfb0sv6m5zkpzgc23qxg-chromium-105.0.5195.52
/nix/store/d1qdf1pagk5j1v71a246l5dnhzwk5vph-vm-test-run-chromium-stable
```
(And also the CI build: https://github.com/NixOS/nixpkgs/runs/8147641017)

There is already another update but I'll merge this first and create additional PRs for chromium and ungoogled-chromium.

The last force push is just a refactoring to document things in the commit message and I also improved the comment in `common.nix`. I hope the `Co-Authored-By` is fine with you @lorenz (seemed like the best way to give credit on GitHub as `Helped-by` and other Git trailers are probably not recognized).

Thanks again @lorenz and @michaeladler!
