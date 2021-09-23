From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13.lld: add postPatch to fix Darwin build
Date: Thu, 23 Sep 2021 02:04:09 +0000
Message-ID: <139043.c925455064@nixpkgs.nixlore.dev>
In-Reply-To: <139043@nixpkgs.nixlore.dev>
References: <139043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139043#issuecomment-925455064
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139043` at d32e0e6b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- chromium <https://gist.github.com/36f7819601a4cacf662de5e922771ec0>
- fast-cli <https://gist.github.com/9c07fce7cdc8f04e4f8d29110542b5c5>
- foo-yc20 <https://gist.github.com/1050a06458a76d8be2b9c9c1e31104a6>
- kapitonov-plugins-pack <https://gist.github.com/3d7a909770e4715eb808749e64679e15>
- puppeteer-cli <https://gist.github.com/92a2bc51ba3aa5f2a9852c917510c1e5>
- purePackages.faust <https://gist.github.com/6f0856dd59a759461506138375a47cfa>
- ungoogled-chromium <https://gist.github.com/1fc939987c6871977d24250d20b23e11>

  14 packages built successfully:

- emscripten
- faust (faust2)
- faust2alqt
- faust2alsa
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faustPhysicalModeling
- faustStk
- lld_13 (llvmPackages_13.lld)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
