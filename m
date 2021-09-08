From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.scp: 0.13.6 -> 0.14.0
Date: Wed, 08 Sep 2021 19:08:54 +0000
Message-ID: <137119.c915497746@nixpkgs.nixlore.dev>
In-Reply-To: <137119@nixpkgs.nixlore.dev>
References: <137119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137119#issuecomment-915497746
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137119` at 92257f63 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- azure-cli <https://gist.github.com/318d860e61b567b9be896d45122e8d18>

  12 packages built successfully:

- ansible (ansible_2_11 ,python39Packages.ansible-core)
- ansible-lint (python39Packages.ansible-lint)
- ansible_2_10 (python39Packages.ansible-base)
- python38Packages.ansible-base
- python38Packages.ansible-core
- python38Packages.ansible-lint
- python38Packages.junos-eznc
- python38Packages.robotframework-sshlibrary
- python38Packages.scp
- python39Packages.junos-eznc
- python39Packages.robotframework-sshlibrary
- python39Packages.scp

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137119` at 92257f63 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- azure-cli <https://gist.github.com/82521ca222202758eafa50b24cc77c27>

  12 packages built successfully:

- ansible (ansible_2_11 ,python39Packages.ansible-core)
- ansible-lint (python39Packages.ansible-lint)
- ansible_2_10 (python39Packages.ansible-base)
- python38Packages.ansible-base
- python38Packages.ansible-core
- python38Packages.ansible-lint
- python38Packages.junos-eznc
- python38Packages.robotframework-sshlibrary
- python38Packages.scp
- python39Packages.junos-eznc
- python39Packages.robotframework-sshlibrary
- python39Packages.scp

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
