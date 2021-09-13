From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.binwalk: 2.3.2 -> 27
Date: Mon, 13 Sep 2021 02:19:51 +0000
Message-ID: <137599.c917783748@nixpkgs.nixlore.dev>
In-Reply-To: <137599@nixpkgs.nixlore.dev>
References: <137599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137599#issuecomment-917783748
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137599` at 2ec1c66f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.binwalk-full <https://gist.github.com/91844d775c49751913b64403e672f9c0>
- python39Packages.binwalk-full <https://gist.github.com/ebb90c0940197cb2c68acc78753ace30>

  2 packages built successfully:

- binwalk (python39Packages.binwalk)
- python38Packages.binwalk

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137599` at 2ec1c66f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- binwalk (python39Packages.binwalk)
- diffoscope
- python38Packages.binwalk
- python38Packages.binwalk-full
- python39Packages.binwalk-full
