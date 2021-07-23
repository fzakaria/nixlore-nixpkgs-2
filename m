From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 99 -> 101
Date: Fri, 23 Jul 2021 14:49:28 +0000
Message-ID: <131158.c885693208@nixpkgs.nixlore.dev>
In-Reply-To: <131158@nixpkgs.nixlore.dev>
References: <131158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131158#issuecomment-885693208
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131158` at 391ac74b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages failed to build:

- emscripten <https://gist.github.com/340e4660173d14ed15a69b8a2e415047>
- faust <https://gist.github.com/af0361aae1f7363b065e2a51a2e60939> (faust2)
- faust2alqt <https://gist.github.com/b10c56c940bfab47a160673cd2ab9a8c>
- faust2alsa <https://gist.github.com/2194422df76fe9a869d77fd2312d332f>
- faust2csound <https://gist.github.com/14b8f37d92843006a1ac9085bd114cf4>
- faust2firefox <https://gist.github.com/4e4b1d68cbb077018e7d6607fcb42f78>
- faust2jack <https://gist.github.com/6c3f6fe0ca5d81b1a513cc7340008c91>
- faust2jackrust <https://gist.github.com/5b9f52e85eb1702156d04765852bcb44>
- faust2jaqt <https://gist.github.com/1dde15decfe3bd0d1b244ab160237321>
- faust2ladspa <https://gist.github.com/f9a987e0ca3f160c12ee26e871ed6da9>
- faust2lv2 <https://gist.github.com/e9fe5516a65dd2e228d0f11a145213e0>
- faustPhysicalModeling <https://gist.github.com/224406c218294412d8e3b82566604596>
- faustStk <https://gist.github.com/a812f21c584fbab608cf895a0c30f939>
- foo-yc20 <https://gist.github.com/247e655af94fce4d5962b2f503699bac>
- kapitonov-plugins-pack <https://gist.github.com/b7fd86b1365d773bfc490ca68dd68872>
- purePackages.faust <https://gist.github.com/6cb101d0b98f7ec231312c5063383ee3>

  1 package built successfully:

- binaryen

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131158` at 391ac74b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  28 packages failed to build:

- emscripten <https://gist.github.com/66a54936cfbb45477ac4f66ca39ef3f9>
- faust <https://gist.github.com/c550f8005736fde521c2f782dbdd650a> (faust2)
- faust2alqt <https://gist.github.com/beeaf3e86669719891bcdd26a0978a75>
- faust2alsa <https://gist.github.com/2b485d0b949462a7d7dd8b4f87750539>
- faust2csound <https://gist.github.com/aaba80a6cd0cdf85bf5a06af29b8cf95>
- faust2firefox <https://gist.github.com/e5c922435537b0c2570502aa23475f84>
- faust2jack <https://gist.github.com/8a060cdba4c8f98b42cc177247f52c22>
- faust2jackrust <https://gist.github.com/570f4d6f2dd6814d25877f7143f416a5>
- faust2jaqt <https://gist.github.com/12dec741f040087cc8e0d4f95998093a>
- faust2ladspa <https://gist.github.com/3a6d239a10e31075c8675154ae712259>
- faust2lv2 <https://gist.github.com/4fb634c2725fa16bfd2f45c2918f40ef>
- faustPhysicalModeling <https://gist.github.com/f2e5070c0a89de635ef579cc7766f7a5>
- faustStk <https://gist.github.com/5e7fa332cbbe0f83a7c81444d9c24bee>
- faustlive <https://gist.github.com/a111fc9151b1c21f59b32b6a6f325f8a>
- foo-yc20 <https://gist.github.com/7fcedb6d80dc80d53b806539e7c6bdea>
- kapitonov-plugins-pack <https://gist.github.com/5d0512a30368e1eff1e691221f08a3a2>
- magnetophonDSP.CharacterCompressor <https://gist.github.com/51b3e8e5eaf942fd2db85cf0fb890ca1>
- magnetophonDSP.CompBus <https://gist.github.com/6da677b35dd9457d95e21eb848a3a941>
- magnetophonDSP.ConstantDetuneChorus <https://gist.github.com/b49679579dff0dcce5e428b7601e1f84>
- magnetophonDSP.LazyLimiter <https://gist.github.com/90baa4252120c4919c678ddbf1c3ebfe>
- magnetophonDSP.MBdistortion <https://gist.github.com/dc3e543240c5b213fca1137ed8619146>
- magnetophonDSP.RhythmDelay <https://gist.github.com/ec7ebe094af85a469899cd61ce5fa8e3>
- magnetophonDSP.faustCompressors <https://gist.github.com/c665860311628db7f9467a8ff8619b22>
- magnetophonDSP.pluginUtils <https://gist.github.com/0b9b1a5d4d7d4d9e0796c00c82b73c28>
- magnetophonDSP.shelfMultiBand <https://gist.github.com/6c9229b4c021201912fd0bdeedd26cf6>
- mooSpace <https://gist.github.com/f558651fe6a8b5df926c44624f4381c4>
- purePackages.faust <https://gist.github.com/dacfeefe7bca98e55481cb6706a4f349>
- tambura <https://gist.github.com/35b832aa6609e6243c1532449782c260>

  1 package skipped due to time constraints:

- magnetophonDSP.VoiceOfFaust

  1 package built successfully:

- binaryen

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
