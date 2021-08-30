From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.minidump: 0.0.18 -> 0.0.19
Date: Mon, 30 Aug 2021 11:21:56 +0000
Message-ID: <136141.c908261222@nixpkgs.nixlore.dev>
In-Reply-To: <136141@nixpkgs.nixlore.dev>
References: <136141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136141#issuecomment-908261222
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136141` at f1518d20 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python38Packages.angr <https://gist.github.com/588f524cae1ed287c02809300813a09a>
- python38Packages.angrop <https://gist.github.com/bbe90e631420defbac44593933fb855d>
- python38Packages.cle <https://gist.github.com/4c51299ffa1cfb8b38b291650de0a63f>
- python39Packages.angr <https://gist.github.com/39691da4f5306cdf18e1bd0e45663228>
- python39Packages.angrop <https://gist.github.com/a68264b7149c00d40d10f5dd27f5b055>
- python39Packages.cle <https://gist.github.com/35252351d6d6acf67ed1d03c8943e57f>

  6 packages built successfully:

- python38Packages.lsassy
- python38Packages.minidump
- python38Packages.pypykatz
- python39Packages.lsassy
- python39Packages.minidump
- python39Packages.pypykatz

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
