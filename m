From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ois: 1.5 -> 1.5.1
Date: Sun, 22 Aug 2021 19:03:53 +0000
Message-ID: <135232.c903315581@nixpkgs.nixlore.dev>
In-Reply-To: <135232@nixpkgs.nixlore.dev>
References: <135232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135232#issuecomment-903315581
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135232` at 72e32060 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- cegui <https://gist.github.com/28cd2a76828a4003b0d0340bb5983170>
- ogre <https://gist.github.com/be51cec07255e0d93372d089f143782d>
- ogre1_10 <https://gist.github.com/c2fb7ed076b82da8bc7706c9c22dd4be>
- ogre1_9 <https://gist.github.com/3f81101e6d302231c571a089d2ebdb39>
- ogrepaged <https://gist.github.com/aeb29af89dd0dfc442cf96fbd82d3362>
- opendungeons <https://gist.github.com/0ae283bcf67ffa1e7a125051b8a005b8>

  2 packages skipped due to time constraints:

- openmw
- stuntrally

  2 packages built successfully:

- mygui
- ois

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135232` at 72e32060 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- ogre1_9 <https://gist.github.com/bb8b6b6cea46eb4517150f6af4797997>
- ogrepaged <https://gist.github.com/1753804fc3d2a62c0e3007d0fd94abb4>
- opendungeons <https://gist.github.com/ba710b461ab4b33cc2a3aec1c37d0758>

  3 packages skipped due to time constraints:

- openmw
- openmw-tes3mp
- stuntrally

  5 packages built successfully:

- cegui
- mygui
- ogre
- ogre1_10
- ois

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
