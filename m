From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maubot: init at 0.1.1
Date: Thu, 20 May 2021 03:09:08 +0000
Message-ID: <123760.c844650153@nixpkgs.nixlore.dev>
In-Reply-To: <123760@nixpkgs.nixlore.dev>
References: <123760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123760#issuecomment-844650153
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123760` at d8924228 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- mautrix-signal <https://gist.github.com/0deae5ea7cb0f85793932caa5c7bff9b>
- mautrix-telegram <https://gist.github.com/1ffee9332a21648c8a7c53772abf5ef3>

  8 packages built successfully:

- maubot
- python38Packages.mautrix (python38Packages.mautrix-appservice)
- python38Packages.prompt_toolkit1
- python38Packages.pyinquirer
- python39Packages.mautrix (python39Packages.mautrix-appservice)
- python39Packages.prompt_toolkit1
- python39Packages.pyinquirer
- tests.trivial

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123760` at d8924228 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- mautrix-signal <https://gist.github.com/7e7aa79044fcc30192236a9570e072c6>
- mautrix-telegram <https://gist.github.com/a799f1a17ea3b3ebed74ca69a1822d95>

  7 packages built successfully:

- maubot
- python38Packages.mautrix (python38Packages.mautrix-appservice)
- python38Packages.prompt_toolkit1
- python38Packages.pyinquirer
- python39Packages.mautrix (python39Packages.mautrix-appservice)
- python39Packages.prompt_toolkit1
- python39Packages.pyinquirer

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
