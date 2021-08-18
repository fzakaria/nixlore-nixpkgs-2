From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.ipyvuetify: 1.7.0 -> 1.8.1
Date: Wed, 18 Aug 2021 13:17:11 +0000
Message-ID: <134646.c901107578@nixpkgs.nixlore.dev>
In-Reply-To: <134646@nixpkgs.nixlore.dev>
References: <134646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134646#issuecomment-901107578
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134646` at 30f794f7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.qiskit <https://gist.github.com/9909334bdfe8c9e0d94738e85cc7ec32>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/8731273b5c2ca630df6d541d3a13bf3f>
- python39Packages.qiskit <https://gist.github.com/92b8d03f241e405d3a5151220ea67c15>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/52edfa9bae9012db6234bca52db5cfba>

  2 packages built successfully:

- python38Packages.ipyvuetify
- python39Packages.ipyvuetify

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134646` at 30f794f7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.ipyvuetify
- python38Packages.qiskit
- python38Packages.qiskit-ibmq-provider
- python39Packages.ipyvuetify
- python39Packages.qiskit
- python39Packages.qiskit-ibmq-provider
