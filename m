From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libyamlcpp: 0.6.3 -> 0.7.0
Date: Sat, 14 Aug 2021 14:08:02 +0000
Message-ID: <133921.c898899101@nixpkgs.nixlore.dev>
In-Reply-To: <133921@nixpkgs.nixlore.dev>
References: <133921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133921#issuecomment-898899101
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133921` at cd20497c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- facter
- globulation2
- ring-daemon

  5 packages failed to build:

- btanks <https://gist.github.com/411ab843d56110cf5782e1eca0594c1e>
- conky <https://gist.github.com/010f7b571a86ab9d9fc72a029c927647>
- nova-filters <https://gist.github.com/70c6bd34d4128d5eb7cd97b500b3b5db>
- toluapp <https://gist.github.com/5fc06b63370e7dbf30a2873e93159d2f>
- wargus <https://gist.github.com/b048b2229f1db3cb2d1b33c9ecb1eb8d>

  5 packages skipped due to time constraints:

- calamares
- mongodb (mongodb-3_4)
- mongodb-3_6
- mongodb-4_0
- mongodb-4_2

  17 packages built successfully:

- brise
- dcm2niix
- fcitx-engines.rime
- fcitx5-rime
- gtklick
- ibus-engines.rime
- interception-tools
- ip2unix
- klick
- librime
- libyamlcpp
- libyamlcpp_0_3
- opencolorio
- openxcom
- osm2xmap
- powerdns
- thinkfan

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'option(YAML_BUILD_SHARED_LIBS "Build Shared Libraries" OFF)' doesn't match anything in file 'CMakeLists.txt'
Near pkgs/development/libraries/libyaml-cpp/default.nix:27:0:
```
   |
27 |     description = "A YAML parser and emitter for C++";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133921` at cd20497c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- ring-daemon

  6 packages failed to build:

- btanks <https://gist.github.com/1cf4f08705415b1d9a3e0ddd33a73874>
- conky <https://gist.github.com/64ff89d4223c87b510337cda930e85fa>
- globulation2 <https://gist.github.com/37923fff6960764679ae1e62df99a9d9>
- micromamba <https://gist.github.com/2cf674a0c003731f68cb10e68a9e8da2>
- toluapp <https://gist.github.com/9f65c508e26a3240f098ca4dcb35ba51>
- wargus <https://gist.github.com/38c78a01dec4a0e62565a42ce8f2ff7c>

  6 packages skipped due to time constraints:

- blender
- calamares
- mongodb (mongodb-3_4)
- mongodb-3_6
- mongodb-4_0
- mongodb-4_2

  22 packages built successfully:

- brise
- d-seams
- dcm2niix
- facter
- fcitx-engines.rime
- fcitx5-rime
- gtklick
- ibus-engines.rime
- interception-tools
- ip2unix
- klick
- librime
- libyamlcpp
- libyamlcpp_0_3
- lua-format
- nova-filters
- opencolorio
- openxcom
- osm2xmap
- powerdns
- rime-data
- thinkfan

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'option(YAML_BUILD_SHARED_LIBS "Build Shared Libraries" OFF)' doesn't match anything in file 'CMakeLists.txt'
Near pkgs/development/libraries/libyaml-cpp/default.nix:27:0:
```
   |
27 |     description = "A YAML parser and emitter for C++";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/nosql/mongodb/mongodb.nix:131:12:
```
    |
131 |     inherit license;
    |            ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
