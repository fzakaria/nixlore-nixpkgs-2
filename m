From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.loguru: unbreak
Date: Tue, 23 Mar 2021 18:49:23 +0000
Message-ID: <117381.c805147525@nixpkgs.nixlore.dev>
In-Reply-To: <117381@nixpkgs.nixlore.dev>
References: <117381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117381#issuecomment-805147525
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117381` at 9f945e9a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- flexget <https://gist.github.com/c20e8dea704d5876d88b9064a1d2e553>
- python39Packages.aria2p <https://gist.github.com/002bffeaa50e3eeb3dd23388126bca68>
- python39Packages.loguru <https://gist.github.com/53506ead7403503b5c060f9fa39ee888>
- python39Packages.notify-py <https://gist.github.com/d05c53d63a69a15812a2a10c8fb7a4d6>
- python39Packages.toggl-cli <https://gist.github.com/3aa47b1a8b34781ee439dadf22f466cc>

  5 packages built successfully:

- mpdevil
- python38Packages.aria2p
- python38Packages.loguru
- python38Packages.notify-py
- python38Packages.toggl-cli

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117381` at 814becd9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- flexget <https://gist.github.com/41d9f062b39dd8334833850a10c93547>
- python39Packages.aria2p <https://gist.github.com/3f9593850ce2f836c34fd5246199686d>
- python39Packages.loguru <https://gist.github.com/63b06e0d4aac8ed98ae460553c55de7a>
- python39Packages.notify-py <https://gist.github.com/9b7f38d46b07f7eb7250e828fc2e1ea9>
- python39Packages.toggl-cli <https://gist.github.com/c9bc14b3458c3daaa3ec542c597d9db6>

  5 packages built successfully:

- mpdevil
- python38Packages.aria2p
- python38Packages.loguru
- python38Packages.notify-py
- python38Packages.toggl-cli

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
