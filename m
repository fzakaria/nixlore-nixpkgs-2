From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Jetbrains on NixOS: Add e2fsprogs
Date: Wed, 18 Aug 2021 11:53:45 +0000
Message-ID: <134616.c901050271@nixpkgs.nixlore.dev>
In-Reply-To: <134616@nixpkgs.nixlore.dev>
References: <134616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134616#issuecomment-901050271
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134616` at 70f3763e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- jetbrains.clion <https://gist.github.com/d95f4bc2471a57a605b57c09e779c06e>
- jetbrains.datagrip <https://gist.github.com/a1df795eca182fff5d96217c77c7a5fa>
- jetbrains.goland <https://gist.github.com/3cd659e8b75a370060abf73d596663ec>
- jetbrains.mps <https://gist.github.com/625c212ea9af3d8c5b82ee6658996ad8>
- jetbrains.phpstorm <https://gist.github.com/103dae29251084ac33f4194c0d32f507>
- jetbrains.pycharm-community <https://gist.github.com/e8835acf470cb58e2e42aae47b85c1a2>
- jetbrains.pycharm-professional <https://gist.github.com/f50b7e4ff02e83ec81cd2072b0aeefb3>
- jetbrains.rider <https://gist.github.com/3fbb48f4906613a81b67abfa5760cf2b>
- jetbrains.ruby-mine <https://gist.github.com/46740c3e78f2250fda1dee2c654bb485>
- jetbrains.webstorm <https://gist.github.com/cd2a0eff02317bbddfca02bb7289cf77>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134616` at 70f3763e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- jetbrains.clion
- jetbrains.datagrip
- jetbrains.goland
- jetbrains.idea-community
- jetbrains.idea-ultimate
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm-community
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.webstorm
