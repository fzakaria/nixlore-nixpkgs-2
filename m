From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ois: 1.5 -> 1.5.1
Date: Thu, 13 May 2021 22:09:08 +0000
Message-ID: <122891.c840863885@nixpkgs.nixlore.dev>
In-Reply-To: <122891@nixpkgs.nixlore.dev>
References: <122891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122891#issuecomment-840863885
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122891` at 7b12b3d7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- cegui <https://gist.github.com/cb724753f2bc6a132f2f3ca1acad3bb7>
- ogre <https://gist.github.com/4d1872596309fba6d26a88032d67df54>
- ogre1_10 <https://gist.github.com/dccf60f557e06aae6e8e64eeff0148c0>
- ogre1_9 <https://gist.github.com/7c2885442377f7e3909857d22aec342d>
- ogrepaged <https://gist.github.com/26568272db0a24ca0b168602137c6963>
- opendungeons <https://gist.github.com/7b16f389dd78721d1d3aa842692e6d93>

  2 packages skipped due to time constraints:

- openmw
- stuntrally

  2 packages built successfully:

- mygui
- ois

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122891` at 7b12b3d7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- ogre1_9 <https://gist.github.com/cd375ad363b5501cdfa581c7252e712e>
- ogrepaged <https://gist.github.com/afc64508623d4132ad3b17413e5d828b>
- opendungeons <https://gist.github.com/fb71f06d7013fca648cc8d9182162261>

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
