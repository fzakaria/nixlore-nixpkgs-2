From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [21.05] ungoogled-chromium: 93.0.4577.82 -> 94.0.4606.54
Date: Fri, 24 Sep 2021 22:46:45 +0000
Message-ID: <139358.c926957015@nixpkgs.nixlore.dev>
In-Reply-To: <139358@nixpkgs.nixlore.dev>
References: <139358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139358#issuecomment-926957015
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139358` at 0f19ca83 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- chromium <https://gist.github.com/af1fee7e2d77c8745d6158f0ed3d2576>
- puppeteer-cli <https://gist.github.com/f686a156aeba436db762882cc6869739>
- ungoogled-chromium <https://gist.github.com/82ca6d1e29725505430f51f8f5d9fd3a>

  1 suggestion:

- warning: unused-argument

Unused argument: `chromiumVersionAtLeast`.
Near pkgs/applications/networking/browsers/chromium/browser.nix:2:12:
```
  |
2 | , channel, chromiumVersionAtLeast
  |            ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
