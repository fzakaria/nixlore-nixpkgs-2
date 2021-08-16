From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ois: 1.5 -> 1.5.1
Date: Mon, 16 Aug 2021 02:34:25 +0000
Message-ID: <134213.c899172459@nixpkgs.nixlore.dev>
In-Reply-To: <134213@nixpkgs.nixlore.dev>
References: <134213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134213#issuecomment-899172459
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134213` at c5b7bf3f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- cegui <https://gist.github.com/0d3c93bb68acb462d4f93c984e0c4c6d>
- ogre <https://gist.github.com/a112c5f208fcdea66facfa88b5ab7426>
- ogre1_10 <https://gist.github.com/0967da1eafd2822023ded7eb1e54617c>
- ogre1_9 <https://gist.github.com/e364c7285c63b263f2e00540e3c5dfef>
- ogrepaged <https://gist.github.com/3dfe0fd53843ddbced1a77fdd0b79249>
- opendungeons <https://gist.github.com/2881f7a47fef175e901c6d53ac89ba90>

  2 packages skipped due to time constraints:

- openmw
- stuntrally

  2 packages built successfully:

- mygui
- ois

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134213` at c5b7bf3f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- ogre1_9 <https://gist.github.com/de26edf4f6a343e3689a9ccfe7908bcb>
- ogrepaged <https://gist.github.com/31b1a68239f84b1099710dc02be5f547>
- opendungeons <https://gist.github.com/0b89385a8dc16dfa3da16f82518be24a>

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
