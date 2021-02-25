From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_14, go_1_15: support colon at start of TZ
Date: Thu, 25 Feb 2021 19:18:18 +0000
Message-ID: <114385.c786140216@nixpkgs.nixlore.dev>
In-Reply-To: <114385@nixpkgs.nixlore.dev>
References: <114385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114385#issuecomment-786140216
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114385` at 953c1b0b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- credhub-cli
- go_1_14
- lefthook
- nomad_0_12

  1 package failed to build:

- grafana-loki <https://gist.github.com/f89858ad56aea3e08665fdd5810887d6>

  12 packages built:

- coyim <https://gist.github.com/6a564eae160fa01b9a6ae88c42c28333>
- galene <https://gist.github.com/be2ff3ebc3e75d98845609ae3e00d65b>
- garble <https://gist.github.com/91d1ce1aa9c83ab1723779da1ac1b630>
- go_1_15 <https://gist.github.com/02ec20807f6a0e6c7a3e26caa8da1c0d>
- ibus-engines.bamboo <https://gist.github.com/bf5bfe99abf62d1a7491319a65130275>
- nncp <https://gist.github.com/a4bd37e1db17cf3c3c06e1ac9b3bbec0>
- nomad <https://gist.github.com/196e25849d8f5083816ea09754ae82d1> (nomad_1_0)
- oauth2_proxy <https://gist.github.com/2d3006b9cf227a512ce0783727c2c698>
- prometheus <https://gist.github.com/6f9cbec1228164f05b249cef610fc88b>
- step-ca <https://gist.github.com/84057dfff733d9ee7616b745b0253b4b>
- trillian <https://gist.github.com/e9b0a7a151071aa83e0c5a3e371fed51>
- v2ray

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/compilers/go/1.15.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
