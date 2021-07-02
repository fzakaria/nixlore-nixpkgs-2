From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ecos: 2.0.7.post1 -> 2.0.8
Date: Fri, 02 Jul 2021 22:48:57 +0000
Message-ID: <129028.c873291001@nixpkgs.nixlore.dev>
In-Reply-To: <129028@nixpkgs.nixlore.dev>
References: <129028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129028#issuecomment-873291001
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129028` at db23ef64 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- python38Packages.cvxpy <https://gist.github.com/6ff9afe2e582b387fa41788f40c90447>
- python38Packages.qiskit <https://gist.github.com/6b4a0b0c0af88028f444c0f984e54d17>
- python38Packages.qiskit-aer <https://gist.github.com/41be92be1cc46bf21f2fbe5e33bc5556>
- python38Packages.qiskit-aqua <https://gist.github.com/434c61216e34a3ffad01ca8062f5e7a7>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/fde3e2ed02db43b5729554d2e2c0499b>
- python38Packages.qiskit-ignis <https://gist.github.com/b9a4e3887f81f46b452ea362c01f0c20>
- python39Packages.cvxpy <https://gist.github.com/7a771a1cbcdcc48412a8505eee0f14d7>
- python39Packages.qiskit <https://gist.github.com/7691bf1c440ef9cad947476a33091f79>
- python39Packages.qiskit-aer <https://gist.github.com/2284530088723894361820146198bceb>
- python39Packages.qiskit-aqua <https://gist.github.com/ffe02474dc03563a0149c6c99f3dd237>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/2a3c4a5998b50db62bd28ba17320e123>
- python39Packages.qiskit-ignis <https://gist.github.com/2dbae126b8844c7ec4e245387bdb59c7>

  2 packages built successfully:

- python38Packages.ecos
- python39Packages.ecos

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
