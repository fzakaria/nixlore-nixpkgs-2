From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic: 1.8 -> 1.8.1
Date: Thu, 15 Apr 2021 02:24:54 +0000
Message-ID: <119477.c820010021@nixpkgs.nixlore.dev>
In-Reply-To: <119477@nixpkgs.nixlore.dev>
References: <119477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119477#issuecomment-820010021
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119477` at 4f6a4bc6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.fastapi <https://gist.github.com/78a2215c25203b6afc250a385eb38c8b>
- python39Packages.fastapi <https://gist.github.com/ed2a26f777726e1128136714f9ad3f5a>

  5 packages built successfully:

- jellyfin-mpv-shim
- python38Packages.hypothesis-auto
- python38Packages.pydantic
- python39Packages.hypothesis-auto
- python39Packages.pydantic

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119477` at 4f6a4bc6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.fastapi <https://gist.github.com/5eb3c0e6e260b0069cafc8e78a89217a>
- python39Packages.fastapi <https://gist.github.com/d4935ed7ef659b3c98daed70f703e1bb>

  5 packages built successfully:

- jellyfin-mpv-shim
- python38Packages.hypothesis-auto
- python38Packages.pydantic
- python39Packages.hypothesis-auto
- python39Packages.pydantic

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
