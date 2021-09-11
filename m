From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: fix detection under crossSystem
Date: Sat, 11 Sep 2021 14:40:38 +0000
Message-ID: <137351.c917418375@nixpkgs.nixlore.dev>
In-Reply-To: <137351@nixpkgs.nixlore.dev>
References: <137351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137351#issuecomment-917418375
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137351` at fd5670af run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  50 packages marked as broken and skipped:

- Literate
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- cassandra_2_1
- cassandra_2_2
- collectd
- collectd-data
- dtools
- echidna
- gtkd
- impressive
- isabelle
- jboss
- odpdown
- onedrive
- openems
- opentsdb
- ovftool
- pig
- polymake
- processing
- python38Packages.cnvkit
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.tensorflowWithCuda
- python39Packages.cnvkit
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.jax
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.tensorflowWithCuda
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- rund
- spark
- spring
- springLobby
- tilix
- tlaps

  51 packages failed to build:

- adoptopenjdk-bin <https://gist.github.com/cd86862503009ecb5d38f071e1c5fe10> (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk8-bootstrap <https://gist.github.com/f234fba6a9e47306c8a08ed507decae5> (adoptopenjdk-hotspot-bin-8)
- apacheKafka <https://gist.github.com/090ca0a8c76c3d0c33285dd03f83f40b> (apacheKafka_2_8)
- apacheKafka_2_7 <https://gist.github.com/8143a1bfe992ca04336aff70d42173f7>
- bazel <https://gist.github.com/a6cce20091bfc2aa60dff978a7b411ce> (bazel_3)
- bazel_0 <https://gist.github.com/d8abeb6015537cdb39a9322adaedabdb> (bazel_0_26)
- bluej <https://gist.github.com/5f2adca5a8ec310213743c7de48611c0>
- charles <https://gist.github.com/aaf63eb99259697c471a2149f094dff0> (charles4)
- clojure <https://gist.github.com/077fe4d3f219066a2828ceea762f82eb>
- cytoscape <https://gist.github.com/03cc7cac42fb16f58cb1720ecf821187>
- dbeaver <https://gist.github.com/378efb2246079a90346f932ae88a1518>
- dbus_java <https://gist.github.com/ca8e2224d8a03cc7daee67fbbc0d6e3c>
- erlang_javac <https://gist.github.com/63f28df5614fef6d24718e64249717ad>
- filebot <https://gist.github.com/75a8d2b24d655d818947383a6ce6ed94>
- freeplane <https://gist.github.com/dd511842baf3f6b602ea231b373cdf59>
- gradle_5 <https://gist.github.com/096ba74cccafa4666546b2b33286be55>
- gradle_6 <https://gist.github.com/4df436e8631f6bbbfaa90eb6e1a76106>
- graylog <https://gist.github.com/c6a030d9457f880707a66d92da4cc2a8>
- greenfoot <https://gist.github.com/f29d6e2adfb29b8468022d71789db166>
- gremlin-console <https://gist.github.com/3184c6411ffa6be5fc313c31ef0aa13c>
- igv <https://gist.github.com/9f8162ef5b479db3c5b321a718a9ee77>
- jdk11 <https://gist.github.com/5d0221b99e9b00a8a6edaafe438c2a74> (openjdk11)
- jdk11_headless <https://gist.github.com/3649acab7def6635bace115c62bfb7c5> (openjdk11_headless)
- jetbrains.clion <https://gist.github.com/9b943dac6717dab2f457f99c5abb3d7f>
- jetbrains.datagrip <https://gist.github.com/9015436c01380c0084abb7dc26393bae>
- jetbrains.goland <https://gist.github.com/b7d8b6b7209ec36ef2bc1d84c03e0648>
- jetbrains.jdk <https://gist.github.com/8c47279dbf3a25a9117c955862b29bdb>
- jetbrains.mps <https://gist.github.com/ef2ce1da39429563ce085cf526cba1ff>
- jetbrains.phpstorm <https://gist.github.com/636bcefc252b5cc842b719a61e06bb61>
- jetbrains.pycharm-community <https://gist.github.com/6dce312614291158bab91666c1671571>
- jetbrains.pycharm-professional <https://gist.github.com/e0b0247d0ab65d2bde92b6b9f40bb4ef>
- jetbrains.rider <https://gist.github.com/330d16412964e128ebe178478f97dbf1>
- jetbrains.ruby-mine <https://gist.github.com/a8af5f2e3ea9a9cfa78c12dbf3dd09e6>
- jetbrains.webstorm <https://gist.github.com/5039039cca916295499316a4c1dae1f5>
- jre8 <https://gist.github.com/de9578983ec4de9712162c6f36ee1420> (jre8_headless)
- libmatthew_java <https://gist.github.com/edc23c8b9fe660f6e9d9f4590339266a>
- logstash <https://gist.github.com/bea2d36345a6953873f518844a0976a0> (logstash6)
- logstash6-oss <https://gist.github.com/eb67aac461cda96d5d2ad31bb947caba>
- metabase <https://gist.github.com/9818ecccd024074af17e8ceab2bacd20>
- mucommander <https://gist.github.com/2e71a99441dc817786339e296046d323>
- netbeans <https://gist.github.com/86c610827ce95cc325039b7265dd7604>
- nzbhydra2 <https://gist.github.com/f4d432a598db034dc23c78fd24266981>
- pdfsam-basic <https://gist.github.com/388c27a7a3af0e92aac7565e51e56300>
- python38Packages.adb-enhanced <https://gist.github.com/f612d5804c4fb9af1eb23e18f8e73558>
- python39Packages.adb-enhanced <https://gist.github.com/39661bf7bb524d8b6dd64422a197beab>
- scenebuilder <https://gist.github.com/06234b2c735814277eedd851f6777cde>
- signal-cli <https://gist.github.com/c15435b4c08f52db78ce87b5f6acfcf2>
- smartgithg <https://gist.github.com/e806959423f4ee81223e8713b4ecb982>
- soapui <https://gist.github.com/1bfbad0414f70012f3870b98f545c473>
- stm32cubemx <https://gist.github.com/8dbf139c7cf8c7675ed0cca250d7adae>
- tlaplus <https://gist.github.com/1b314523895d780fdfb27a990b0d28c4>

  479 packages skipped due to time constraints:

- DisnixWebService
- R
- _1password
- _7zz
- abcl
- adapta-gtk-theme
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- adoptopenjdk-hotspot-bin-16
- adoptopenjdk-icedtea-web
- adoptopenjdk-jre-bin (adoptopenjdk-jre-hotspot-bin-11)
- ...

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
