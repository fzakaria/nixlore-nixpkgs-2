From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk8: fix sprintf patch
Date: Wed, 02 Jun 2021 04:57:02 +0000
Message-ID: <125326.c852721855@nixpkgs.nixlore.dev>
In-Reply-To: <125326@nixpkgs.nixlore.dev>
References: <125326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125326#issuecomment-852721855
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125326` at fa44962d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- impressive
- opentsdb
- pig
- polymake
- processing
- python38Packages.cnvkit
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python39Packages.cnvkit
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- spark
- spring
- springLobby

  12 packages failed to build:

- belle-sip <https://gist.github.com/8bb2bbad257f35f1dcc0bc6aa3e5b3c2>
- chromium <https://gist.github.com/55f5eb637d0cb373388b3d7e56cad497>
- lime <https://gist.github.com/50ac2a73eac8b5ff07747208ceba05cc>
- monosat <https://gist.github.com/266c54db42bb19aa11a0a5d0151ed689>
- openmodelica <https://gist.github.com/e59baf12861c6a63c8412391caf06011>
- puppeteer-cli <https://gist.github.com/ee5d9c9decb150fa82ab534e52a5742a>
- python38Packages.monosat <https://gist.github.com/173e78f299a77aebcb7b9ac27ff6a440>
- python38Packages.skein <https://gist.github.com/590c8461f211696a18e2fe47bf6e7af5>
- python39Packages.monosat <https://gist.github.com/89fd89faa0d4ef2b1ec2ad0ba36afeb1>
- python39Packages.skein <https://gist.github.com/ed7f9a766a68b00e7875495a37e32c27>
- signald <https://gist.github.com/eda84a2b3c9e3795a4c91f2bd7c76c7a>
- ungoogled-chromium <https://gist.github.com/82acc7e30f7d6b9e98198d6a74c3c204>

  42 packages skipped due to time constraints:

- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- bazel_0_29
- bazel_1
- buck
- ccache
- ccacheStdenv
- collectd
- collectd-data
- ...

  132 packages built successfully:

- DisnixWebService
- R
- alloy (alloy5)
- alloy4
- amidst
- antlr
- antlr3 (antlr3_5)
- antlr3_4
- antlr4 (antlr4_8)
- apache-jena
- apache-jena-fuseki
- apacheKafka_2_4
- apacheKafka_2_5
- ape
- apeClex
- asciidoc-full
- asciidoc-full-with-plugins
- async-profiler
- bazel_0 (bazel_0_26)
- btrbk
- cassandra (cassandra_3_11)
- cassandra_3_0
- charles3
- chrome-gnome-shell
- dbus_java
- disorderfs
- diylc
- domination
- dotty
- drip
- dwarf-fortress-packages.legends-browser
- elasticmq-server-bin
- elasticsearch (elasticsearch6)
- elasticsearch-oss (elasticsearch6-oss)
- elasticsearchPlugins.analysis-icu
- elasticsearchPlugins.analysis-lemmagen
- elasticsearchPlugins.analysis-phonetic
- elasticsearchPlugins.discovery-ec2
- elasticsearchPlugins.ingest-attachment
- elasticsearchPlugins.repository-gcs
- elasticsearchPlugins.repository-s3
- elasticsearchPlugins.search-guard
- fop
- freemind
- freenet
- freeplane
- galen
- gcs
- global-platform-pro
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gradle (gradle_7)
- gradle_4 (gradle_4_10)
- gradle_5
- gradle_6
- haskellPackages.H
- haskellPackages.hzk
- haskellPackages.ihaskell-inline-r
- haskellPackages.inline-r
- igraph
- ili2c
- jadx
- jasmin
- javaCup
- javaPackages.junit_4_12
- javaPackages.mavenHello_1_0
- javaPackages.mavenHello_1_1
- jd-gui
- jdepend
- jing (jing-trang)
- jitsi
- jmol
- jpexs
- jre8 (jre8_headless)
- rep (kakounePlugins.rep)
- keystore-explorer
- libmatthew_java
- ma1sd
- mill
- mucommander
- neo4j
- pantheon.elementary-session-settings
- patroni
- pdftk
- perl530Packages.InlineJava
- perl530Packages.NetZooKeeper
- perl532Packages.InlineJava
- perl532Packages.NetZooKeeper
- plantuml-server
- pmd
- python38Packages.cozy
- python38Packages.explorerscript
- python38Packages.kazoo
- python38Packages.kmapper
- python38Packages.python-igraph
- python38Packages.skytemple-dtef
- python38Packages.skytemple-files
- python38Packages.skytemple-ssb-debugger
- python38Packages.zake
- python39Packages.cozy
- python39Packages.explorerscript
- python39Packages.kazoo
- python39Packages.kmapper
- python39Packages.python-igraph
- python39Packages.skytemple-dtef
- python39Packages.skytemple-files
- python39Packages.skytemple-ssb-debugger
- python39Packages.zake
- rabbitmq-java-client
- rhino
- scala (scala_2_13)
- scala_2_10
- scala_2_11
- scala_2_12
- scli
- shattered-pixel-dungeon
- signal-cli
- skytemple
- sweethome3d.application
- sweethome3d.furniture-editor
- sweethome3d.textures-editor
- swiProlog
- tlaplus
- udiskie
- xmloscopy
- zk-shell
- zkfuse
- zookeeper
- zookeeper_mt

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
