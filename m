From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.0.0-rc95 -> 1.0.0
Date: Tue, 22 Jun 2021 07:24:26 +0000
Message-ID: <127760.c865667202@nixpkgs.nixlore.dev>
In-Reply-To: <127760@nixpkgs.nixlore.dev>
References: <127760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127760#issuecomment-865667202
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127760` at 655144b2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ignite <https://gist.github.com/34779ae102148a614ef66e159041d82c>

  6 packages built successfully:

- buildah
- cri-o
- hercules-ci-agent
- k3s
- podman
- runc

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 127760` at 655144b2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- buildah
- cri-o
- hercules-ci-agent
- ignite
- k3s
- nvidia-podman
- podman
- runc
