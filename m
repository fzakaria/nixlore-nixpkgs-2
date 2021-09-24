From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 93.0.4577.82 -> 94.0.4606.54
Date: Fri, 24 Sep 2021 12:29:42 +0000
Message-ID: <139315.c926586875@nixpkgs.nixlore.dev>
In-Reply-To: <139315@nixpkgs.nixlore.dev>
References: <139315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139315#issuecomment-926586875
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139315` at afaf8d09 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- chromium <https://gist.github.com/1f0a70e509efeee1326068e757e2912d>
- fast-cli <https://gist.github.com/fb7667b8438daf6fb0bbfcfd57587ae8>
- puppeteer-cli <https://gist.github.com/97d494e108c6544385533fe8f23fd688>
- ungoogled-chromium <https://gist.github.com/51b701fa7721181c8fd4df186897fb53>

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
