From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] geckodriver: 0.26.0 -> 0.29.1
Date: Sun, 11 Apr 2021 16:39:00 +0000
Message-ID: <119164.c817335672@nixpkgs.nixlore.dev>
In-Reply-To: <119164@nixpkgs.nixlore.dev>
References: <119164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119164#issuecomment-817335672
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119164` at 2d7952cd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- geckodriver <https://gist.github.com/64a383d39988626ddc136eadd0ef511d>
- python38Packages.robotframework-selenium2library <https://gist.github.com/b2463274b920d99c0a3205fa47da1a49>
- python38Packages.robotframework-seleniumlibrary <https://gist.github.com/925655bb4a87d5260dbfb8362e1ba1be>
- python38Packages.selenium <https://gist.github.com/540a24db62a11e64ca573fc6e89f7d1d>
- python38Packages.splinter <https://gist.github.com/4229989a03a5ef0e193cd394ae943048>
- python39Packages.robotframework-selenium2library <https://gist.github.com/a7627477eccf47502307f2ef932f93b5>
- python39Packages.robotframework-seleniumlibrary <https://gist.github.com/a62c0e55e090f7b409b764e9b0d753dc>
- python39Packages.selenium <https://gist.github.com/53fb7a557e78502773575fd80ab3d6c1>
- python39Packages.splinter <https://gist.github.com/267851fd0899e20c81faa969379982dd>
- searx <https://gist.github.com/471c104c1fbb6e68154eb97a80cf1978>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119164` at 2d7952cd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- geckodriver <https://gist.github.com/8f1617076f69429d500227e632a5e2ef>
- python38Packages.robotframework-selenium2library <https://gist.github.com/8fe6e86af0a82830121e44e18da95e82>
- python38Packages.robotframework-seleniumlibrary <https://gist.github.com/63c823c811e927559a50d436310c39be>
- python38Packages.selenium <https://gist.github.com/d0ddd86e8b9dbb40f2f385ec181a024e>
- python38Packages.splinter <https://gist.github.com/098c4a574ad8c28b34f2ba860bf99cbc>
- python39Packages.robotframework-selenium2library <https://gist.github.com/415cde5ae5a96e678aa9fa44639590c9>
- python39Packages.robotframework-seleniumlibrary <https://gist.github.com/67a999d51459ad355cd7a6b85e6dbab1>
- python39Packages.selenium <https://gist.github.com/6a4fa991cc1747fee0c6e8825591df24>
- python39Packages.splinter <https://gist.github.com/0072fc4732224f5058f21767b00fd843>
- searx <https://gist.github.com/4e2f1408a7866f970d476095e3281bf3>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
