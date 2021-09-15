From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.7p2 -> 1.9.8
Date: Wed, 15 Sep 2021 13:48:47 +0000
Message-ID: <138007.c920035576@nixpkgs.nixlore.dev>
In-Reply-To: <138007@nixpkgs.nixlore.dev>
References: <138007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138007#issuecomment-920035576
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138007` at e0618e34 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- charliecloud <https://gist.github.com/646947829c42b7965d1dc568f044d000>
- interlock <https://gist.github.com/5250320ce8aab9ffa0777a5643bf1760>
- lxqt.lxqt-sudo <https://gist.github.com/d593ab2246c69dbc79e25e03e624a1f4>
- passExtensions.pass-tomb <https://gist.github.com/9eaf1f6afe9f975f98e18c5e8a967a40>
- qsudo <https://gist.github.com/6170f0e48fdf5f4b68fb652b9c200b08>
- sudo <https://gist.github.com/0f2fed46d1a74b40265c309036b19427>
- tomb <https://gist.github.com/9028038f586fad7a5f67e44bde743d10>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 138007` at e0618e34 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- charliecloud
- interlock
- lxqt.lxqt-sudo
- passExtensions.pass-tomb
- qsudo
- sudo
- tests.trivial
- tomb
