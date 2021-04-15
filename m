From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: build without jit by default
Date: Thu, 15 Apr 2021 08:22:07 +0000
Message-ID: <119506.c820225420@nixpkgs.nixlore.dev>
In-Reply-To: <119506@nixpkgs.nixlore.dev>
References: <119506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119506#issuecomment-820225420
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119506` at 6852f665 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  526 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aldor
- aqemu
- asymptote
- autotrace
- bareos
- beignet
- belle-sip
- betaflight-configurator
- bless
- ...

  4549 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- R
- abcl
- abiword
- accountsservice
- acd-cli
- acsccid
- ...

  29 packages built successfully:

- _3llo
- bcat
- bundler-audit
- drake
- foreman
- gist
- git-fame
- hiera-eyaml
- homesick
- maphosts
- matter-compiler
- nix-top
- nix-universal-prefetch
- ocl-icd
- overcommit
- puppet-lint
- pws
- rake
- reckon
- redis-dump
- ronn
- ruby (ruby_2_6)
- ruby-zoom
- ruby_3_0
- rubyripper
- rufo
- teamocil
- tmuxPlugins.jump
- wayback_machine_downloader

--------

Result of `nixpkgs-review pr 119506` at 6852f665 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  471 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- aldor
- aqemu
- atom-beta
- autotrace
- bareos
- bonfire
- cassandra_2_1
- cassandra_2_2
- dmd
- ...

  1 package failed to build:

- rubyPackages_3_0.scrypt <https://gist.github.com/7692d642246c4b23c6179a8fd41a53a1>

  5571 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- R
- Sylk
- _1password-gui
- _3llo
- abcl
- abiword
- ...

  450 packages built successfully:

- bundler
- colorls
- drake
- git-fame
- lolcat
- maphosts
- matter-compiler
- ocl-icd
- overcommit
- pry
- puppet-lint
- pws
- rake
- ronn
- ruby (ruby_2_6)
- ruby-zoom
- rubyPackages.CFPropertyList (rubyPackages_2_6.CFPropertyList)
- rubyPackages.RubyInline (rubyPackages_2_6.RubyInline)
- rubyPackages.ZenTest (rubyPackages_2_6.ZenTest)
- rubyPackages.actionmailer (rubyPackages_2_6.actionmailer)
- rubyPackages.actionpack (rubyPackages_2_6.actionpack)
- rubyPackages.actionview (rubyPackages_2_6.actionview)
- rubyPackages.activejob (rubyPackages_2_6.activejob)
- rubyPackages.activemodel (rubyPackages_2_6.activemodel)
- rubyPackages.activerecord (rubyPackages_2_6.activerecord)
- rubyPackages.activesupport (rubyPackages_2_6.activesupport)
- rubyPackages.addressable (rubyPackages_2_6.addressable)
- rubyPackages.ast (rubyPackages_2_6.ast)
- rubyPackages.atomos (rubyPackages_2_6.atomos)
- rubyPackages.builder (rubyPackages_2_6.builder)
- rubyPackages.claide (rubyPackages_2_6.claide)
- rubyPackages.clamp (rubyPackages_2_6.clamp)
- rubyPackages.cocoapods (rubyPackages_2_6.cocoapods)
- rubyPackages.cocoapods-core (rubyPackages_2_6.cocoapods-core)
- rubyPackages.cocoapods-deintegrate (rubyPackages_2_6.cocoapods-deintegrate)
- rubyPackages.cocoapods-downloader (rubyPackages_2_6.cocoapods-downloader)
- rubyPackages.cocoapods-plugins (rubyPackages_2_6.cocoapods-plugins)
- rubyPackages.cocoapods-search (rubyPackages_2_6.cocoapods-search)
- rubyPackages.cocoapods-stats (rubyPackages_2_6.cocoapods-stats)
- rubyPackages.cocoapods-testing (rubyPackages_2_6.cocoapods-testing)
- rubyPackages.cocoapods-trunk (rubyPackages_2_6.cocoapods-trunk)
- rubyPackages.cocoapods-try (rubyPackages_2_6.cocoapods-try)
- rubyPackages.coderay (rubyPackages_2_6.coderay)
- rubyPackages.colorator (rubyPackages_2_6.colorator)
- rubyPackages.colored (rubyPackages_2_6.colored)
- rubyPackages.colored2 (rubyPackages_2_6.colored2)
- rubyPackages.concurrent-ruby (rubyPackages_2_6.concurrent-ruby)
- rubyPackages.crass (rubyPackages_2_6.crass)
- rubyPackages.daemons (rubyPackages_2_6.daemons)
- rubyPackages.data_objects (rubyPackages_2_6.data_objects)
- rubyPackages.diff-lcs (rubyPackages_2_6.diff-lcs)
- rubyPackages.docile (rubyPackages_2_6.docile)
- rubyPackages.domain_name (rubyPackages_2_6.domain_name)
- rubyPackages.dotenv (rubyPackages_2_6.dotenv)
- rubyPackages.erubi (rubyPackages_2_6.erubi)
- rubyPackages.escape (rubyPackages_2_6.escape)
- rubyPackages.excon (rubyPackages_2_6.excon)
- rubyPackages.faraday-net_http (rubyPackages_2_6.faraday-net_http)
- rubyPackages.ffi (rubyPackages_2_6.ffi)
- rubyPackages.ffi-compiler (rubyPackages_2_6.ffi-compiler)
- rubyPackages.fog-core (rubyPackages_2_6.fog-core)
- rubyPackages.fog-json (rubyPackages_2_6.fog-json)
- rubyPackages.formatador (rubyPackages_2_6.formatador)
- rubyPackages.forwardable-extended (rubyPackages_2_6.forwardable-extended)
- rubyPackages.fourflusher (rubyPackages_2_6.fourflusher)
- rubyPackages.fuzzy_match (rubyPackages_2_6.fuzzy_match)
- rubyPackages.globalid (rubyPackages_2_6.globalid)
- rubyPackages.highline (rubyPackages_2_6.highline)
- rubyPackages.http-cookie (rubyPackages_2_6.http-cookie)
- rubyPackages.httpclient (rubyPackages_2_6.httpclient)
- rubyPackages.i18n (rubyPackages_2_6.i18n)
- rubyPackages.jekyll-watch (rubyPackages_2_6.jekyll-watch)
- rubyPackages.jmespath (rubyPackages_2_6.jmespath)
- rubyPackages.json (rubyPackages_2_6.json)
- rubyPackages.jwt (rubyPackages_2_6.jwt)
- rubyPackages.kramdown (rubyPackages_2_6.kramdown)
- rubyPackages.kramdown-parser-gfm (rubyPackages_2_6.kramdown-parser-gfm)
- rubyPackages.liquid (rubyPackages_2_6.liquid)
- rubyPackages.listen (rubyPackages_2_6.listen)
- rubyPackages.loofah (rubyPackages_2_6.loofah)
- rubyPackages.mab (rubyPackages_2_6.mab)
- rubyPackages.mail (rubyPackages_2_6.mail)
- rubyPackages.mercenary (rubyPackages_2_6.mercenary)
- rubyPackages.method_source (rubyPackages_2_6.method_source)
- rubyPackages.mime-types (rubyPackages_2_6.mime-types)
- rubyPackages.mime-types-data (rubyPackages_2_6.mime-types-data)
- rubyPackages.mini_mime (rubyPackages_2_6.mini_mime)
- rubyPackages.mini_portile2 (rubyPackages_2_6.mini_portile2)
- rubyPackages.minitest (rubyPackages_2_6.minitest)
- rubyPackages.molinillo (rubyPackages_2_6.molinillo)
- rubyPackages.multi_json (rubyPackages_2_6.multi_json)
- rubyPackages.multipart-post (rubyPackages_2_6.multipart-post)
- rubyPackages.nanaimo (rubyPackages_2_6.nanaimo)
- rubyPackages.nap (rubyPackages_2_6.nap)
- rubyPackages.native-package-installer (rubyPackages_2_6.native-package-installer)
- rubyPackages.net-ssh (rubyPackages_2_6.net-ssh)
- rubyPackages.netrc (rubyPackages_2_6.netrc)
- rubyPackages.nokogiri (rubyPackages_2_6.nokogiri)
- rubyPackages.parallel (rubyPackages_2_6.parallel)
- rubyPackages.pathutil (rubyPackages_2_6.pathutil)
- rubyPackages.pkg-config (rubyPackages_2_6.pkg-config)
- rubyPackages.polyglot (rubyPackages_2_6.polyglot)
- rubyPackages.pry (rubyPackages_2_6.pry)
- rubyPackages.public_suffix (rubyPackages_2_6.public_suffix)
- rubyPackages.racc (rubyPackages_2_6.racc)
- rubyPackages.rack (rubyPackages_2_6.rack)
- rubyPackages.rack-protection (rubyPackages_2_6.rack-protection)
- rubyPackages.rack-test (rubyPackages_2_6.rack-test)
- rubyPackages.rails-dom-testing (rubyPackages_2_6.rails-dom-testing)
- rubyPackages.rails-html-sanitizer (rubyPackages_2_6.rails-html-sanitizer)
- rubyPackages.rainbow (rubyPackages_2_6.rainbow)
- rubyPackages.rake (rubyPackages_2_6.rake)
- rubyPackages.rb-fsevent (rubyPackages_2_6.rb-fsevent)
- rubyPackages.rb-inotify (rubyPackages_2_6.rb-inotify)
- rubyPackages.redis (rubyPackages_2_6.redis)
- rubyPackages.redis-store (rubyPackages_2_6.redis-store)
- rubyPackages.regexp_parser (rubyPackages_2_6.regexp_parser)
- rubyPackages.rexml (rubyPackages_2_6.rexml)
- rubyPackages.rouge (rubyPackages_2_6.rouge)
- rubyPackages.rspec-support (rubyPackages_2_6.rspec-support)
- rubyPackages.ruby-progressbar (rubyPackages_2_6.ruby-progressbar)
- rubyPackages.ruby2_keywords (rubyPackages_2_6.ruby2_keywords)
- rubyPackages.rubyzip (rubyPackages_2_6.rubyzip)
- rubyPackages.safe_yaml (rubyPackages_2_6.safe_yaml)
- rubyPackages.simplecov-html (rubyPackages_2_6.simplecov-html)
- rubyPackages.simplecov_json_formatter (rubyPackages_2_6.simplecov_json_formatter)
- rubyPackages.slather (rubyPackages_2_6.slather)
- rubyPackages.sprockets (rubyPackages_2_6.sprockets)
- rubyPackages.terminal-table (rubyPackages_2_6.terminal-table)
- rubyPackages.thor (rubyPackages_2_6.thor)
- rubyPackages.tilt (rubyPackages_2_6.tilt)
- rubyPackages.treetop (rubyPackages_2_6.treetop)
- rubyPackages.tzinfo (rubyPackages_2_6.tzinfo)
- rubyPackages.unf (rubyPackages_2_6.unf)
- rubyPackages.unf_ext (rubyPackages_2_6.unf_ext)
- rubyPackages.unicode-display_width (rubyPackages_2_6.unicode-display_width)
- rubyPackages.websocket-driver (rubyPackages_2_6.websocket-driver)
- rubyPackages.websocket-extensions (rubyPackages_2_6.websocket-extensions)
- rubyPackages.xcodeproj (rubyPackages_2_6.xcodeproj)
- rubyPackages.xctasks (rubyPackages_2_6.xctasks)
- rubyPackages.zeitwerk (rubyPackages_2_6.zeitwerk)
- rubyPackages_2_7.CFPropertyList
- rubyPackages_2_7.RubyInline
- rubyPackages_2_7.ZenTest
- rubyPackages_2_7.actionpack
- rubyPackages_2_7.actionview
- rubyPackages_2_7.activejob
- rubyPackages_2_7.activemodel
- rubyPackages_2_7.activerecord
- rubyPackages_2_7.activesupport
- rubyPackages_2_7.addressable
- rubyPackages_2_7.ast
- rubyPackages_2_7.atomos
- rubyPackages_2_7.builder
- rubyPackages_2_7.certified
- rubyPackages_2_7.claide
- rubyPackages_2_7.clamp
- rubyPackages_2_7.cocoapods
- rubyPackages_2_7.cocoapods-core
- rubyPackages_2_7.cocoapods-deintegrate
- rubyPackages_2_7.cocoapods-downloader
- rubyPackages_2_7.cocoapods-plugins
- rubyPackages_2_7.cocoapods-search
- rubyPackages_2_7.cocoapods-stats
- rubyPackages_2_7.cocoapods-testing
- rubyPackages_2_7.cocoapods-trunk
- rubyPackages_2_7.cocoapods-try
- rubyPackages_2_7.coderay
- rubyPackages_2_7.colorator
- rubyPackages_2_7.colored
- rubyPackages_2_7.colored2
- rubyPackages_2_7.concurrent-ruby
- rubyPackages_2_7.crass
- rubyPackages_2_7.diff-lcs
- rubyPackages_2_7.docile
- rubyPackages_2_7.domain_name
- rubyPackages_2_7.dotenv
- rubyPackages_2_7.erubi
- rubyPackages_2_7.escape
- rubyPackages_2_7.excon
- rubyPackages_2_7.faraday-net_http
- rubyPackages_2_7.fog-core
- rubyPackages_2_7.fog-json
- rubyPackages_2_7.formatador
- rubyPackages_2_7.forwardable-extended
- rubyPackages_2_7.fourflusher
- rubyPackages_2_7.fuzzy_match
- rubyPackages_2_7.globalid
- rubyPackages_2_7.hashie
- rubyPackages_2_7.highline
- rubyPackages_2_7.http-accept
- rubyPackages_2_7.http-cookie
- rubyPackages_2_7.i18n
- rubyPackages_2_7.jmespath
- rubyPackages_2_7.json_pure
- rubyPackages_2_7.jwt
- rubyPackages_2_7.kramdown
- rubyPackages_2_7.kramdown-parser-gfm
- rubyPackages_2_7.kramdown-rfc2629
- rubyPackages_2_7.liquid
- rubyPackages_2_7.loofah
- rubyPackages_2_7.mab
- rubyPackages_2_7.mail
- rubyPackages_2_7.mercenary
- rubyPackages_2_7.method_source
- rubyPackages_2_7.mime-types
- rubyPackages_2_7.mime-types-data
- rubyPackages_2_7.mini_mime
- rubyPackages_2_7.mini_portile2
- rubyPackages_2_7.minitest
- rubyPackages_2_7.molinillo
- rubyPackages_2_7.multi_json
- rubyPackages_2_7.multipart-post
- rubyPackages_2_7.mustermann
- rubyPackages_2_7.nanaimo
- rubyPackages_2_7.nap
- rubyPackages_2_7.native-package-installer
- rubyPackages_2_7.netrc
- rubyPackages_2_7.nokogiri
- rubyPackages_2_7.parallel
- rubyPackages_2_7.parser
- rubyPackages_2_7.pathutil
- rubyPackages_2_7.pkg-config
- rubyPackages_2_7.polyglot
- rubyPackages_2_7.public_suffix
- rubyPackages_2_7.racc
- rubyPackages_2_7.rack
- rubyPackages_2_7.rack-protection
- rubyPackages_2_7.rack-test
- rubyPackages_2_7.rails-dom-testing
- rubyPackages_2_7.rails-html-sanitizer
- rubyPackages_2_7.rainbow
- rubyPackages_2_7.rake
- rubyPackages_2_7.rb-fsevent
- rubyPackages_2_7.redis
- rubyPackages_2_7.regexp_parser
- rubyPackages_2_7.rexml
- rubyPackages_2_7.rspec-core
- rubyPackages_2_7.rspec-expectations
- rubyPackages_2_7.rspec-mocks
- rubyPackages_2_7.rspec-support
- rubyPackages_2_7.rubocop-ast
- rubyPackages_2_7.ruby-progressbar
- rubyPackages_2_7.ruby2_keywords
- rubyPackages_2_7.rubyzip
- rubyPackages_2_7.safe_yaml
- rubyPackages_2_7.simplecov-html
- rubyPackages_2_7.simplecov_json_formatter
- rubyPackages_2_7.sprockets
- rubyPackages_2_7.terminal-table
- rubyPackages_2_7.thor
- rubyPackages_2_7.tilt
- rubyPackages_2_7.tzinfo
- rubyPackages_2_7.unf
- rubyPackages_2_7.unf_ext
- rubyPackages_2_7.unicode-display_width
- rubyPackages_2_7.websocket-driver
- rubyPackages_2_7.websocket-extensions
- rubyPackages_2_7.xcodeproj
- rubyPackages_2_7.xctasks
- rubyPackages_2_7.zeitwerk
- rubyPackages_3_0.CFPropertyList
- rubyPackages_3_0.RubyInline
- rubyPackages_3_0.ZenTest
- rubyPackages_3_0.actioncable
- rubyPackages_3_0.actionmailer
- rubyPackages_3_0.actionpack
- rubyPackages_3_0.actionview
- rubyPackages_3_0.activejob
- rubyPackages_3_0.activemodel
- rubyPackages_3_0.activerecord
- rubyPackages_3_0.activesupport
- rubyPackages_3_0.addressable
- rubyPackages_3_0.ast
- rubyPackages_3_0.atomos
- rubyPackages_3_0.awesome_print
- rubyPackages_3_0.bacon
- rubyPackages_3_0.builder
- rubyPackages_3_0.byebug
- rubyPackages_3_0.camping
- rubyPackages_3_0.certified
- rubyPackages_3_0.charlock_holmes
- rubyPackages_3_0.claide
- rubyPackages_3_0.clamp
- rubyPackages_3_0.cocoapods
- rubyPackages_3_0.cocoapods-acknowledgements
- rubyPackages_3_0.cocoapods-clean_build_phases_scripts
- rubyPackages_3_0.cocoapods-core
- rubyPackages_3_0.cocoapods-coverage
- rubyPackages_3_0.cocoapods-deintegrate
- rubyPackages_3_0.cocoapods-deploy
- rubyPackages_3_0.cocoapods-disable-podfile-validations
- rubyPackages_3_0.cocoapods-downloader
- rubyPackages_3_0.cocoapods-fix-react-native
- rubyPackages_3_0.cocoapods-git_url_rewriter
- rubyPackages_3_0.cocoapods-keys
- rubyPackages_3_0.cocoapods-plugins
- rubyPackages_3_0.cocoapods-search
- rubyPackages_3_0.cocoapods-stats
- rubyPackages_3_0.cocoapods-testing
- rubyPackages_3_0.cocoapods-trunk
- rubyPackages_3_0.cocoapods-try
- rubyPackages_3_0.cocoapods-update-if-you-dare
- rubyPackages_3_0.cocoapods-whitelist
- rubyPackages_3_0.cocoapods-wholemodule
- rubyPackages_3_0.coderay
- rubyPackages_3_0.colorator
- rubyPackages_3_0.colored
- rubyPackages_3_0.colored2
- rubyPackages_3_0.concurrent-ruby
- rubyPackages_3_0.crass
- rubyPackages_3_0.daemons
- rubyPackages_3_0.data_objects
- rubyPackages_3_0.dep-selector-libgecode
- rubyPackages_3_0.diff-lcs
- rubyPackages_3_0.digest-sha3
- rubyPackages_3_0.do_sqlite3
- rubyPackages_3_0.docile
- rubyPackages_3_0.domain_name
- rubyPackages_3_0.dotenv
- rubyPackages_3_0.em-websocket
- rubyPackages_3_0.erubi
- rubyPackages_3_0.escape
- rubyPackages_3_0.eventmachine
- rubyPackages_3_0.excon
- rubyPackages_3_0.faraday
- rubyPackages_3_0.faraday-net_http
- rubyPackages_3_0.ffi
- rubyPackages_3_0.ffi-compiler
- rubyPackages_3_0.fog-core
- rubyPackages_3_0.fog-json
- rubyPackages_3_0.formatador
- rubyPackages_3_0.fourflusher
- rubyPackages_3_0.fuzzy_match
- rubyPackages_3_0.gitlab-markup
- rubyPackages_3_0.globalid
- rubyPackages_3_0.highline
- rubyPackages_3_0.hike
- rubyPackages_3_0.hitimes
- rubyPackages_3_0.http-accept
- rubyPackages_3_0.httpclient
- rubyPackages_3_0.i18n
- rubyPackages_3_0.iconv
- rubyPackages_3_0.jbuilder
- rubyPackages_3_0.jmespath
- rubyPackages_3_0.json
- rubyPackages_3_0.json_pure
- rubyPackages_3_0.jwt
- rubyPackages_3_0.kramdown
- rubyPackages_3_0.kramdown-parser-gfm
- rubyPackages_3_0.libxml-ruby
- rubyPackages_3_0.loofah
- rubyPackages_3_0.mab
- rubyPackages_3_0.magic
- rubyPackages_3_0.mail
- rubyPackages_3_0.markaby
- rubyPackages_3_0.mercenary
- rubyPackages_3_0.method_source
- rubyPackages_3_0.mime-types
- rubyPackages_3_0.mime-types-data
- rubyPackages_3_0.mini_mime
- rubyPackages_3_0.mini_portile2
- rubyPackages_3_0.minitest
- rubyPackages_3_0.molinillo
- rubyPackages_3_0.multi_json
- rubyPackages_3_0.multipart-post
- rubyPackages_3_0.mustermann
- rubyPackages_3_0.nanaimo
- rubyPackages_3_0.nap
- rubyPackages_3_0.native-package-installer
- rubyPackages_3_0.ncursesw
- rubyPackages_3_0.net-scp
- rubyPackages_3_0.net-ssh
- rubyPackages_3_0.netrc
- rubyPackages_3_0.nio4r
- rubyPackages_3_0.nokogiri
- rubyPackages_3_0.osx_keychain
- rubyPackages_3_0.parser
- rubyPackages_3_0.pcaprub
- rubyPackages_3_0.pkg-config
- rubyPackages_3_0.polyglot
- rubyPackages_3_0.pry
- rubyPackages_3_0.pry-byebug
- rubyPackages_3_0.pry-doc
- rubyPackages_3_0.public_suffix
- rubyPackages_3_0.puma
- rubyPackages_3_0.racc
- rubyPackages_3_0.rack
- rubyPackages_3_0.rack-protection
- rubyPackages_3_0.rack-test
- rubyPackages_3_0.rails-dom-testing
- rubyPackages_3_0.rails-html-sanitizer
- rubyPackages_3_0.railties
- rubyPackages_3_0.rainbow
- rubyPackages_3_0.rake
- rubyPackages_3_0.rb-inotify
- rubyPackages_3_0.rb-readline
- rubyPackages_3_0.rbnacl
- rubyPackages_3_0.re2
- rubyPackages_3_0.redcarpet
- rubyPackages_3_0.redis
- rubyPackages_3_0.redis-rack
- rubyPackages_3_0.redis-store
- rubyPackages_3_0.regexp_parser
- rubyPackages_3_0.rexml
- rubyPackages_3_0.rouge
- rubyPackages_3_0.rpam2
- rubyPackages_3_0.rspec
- rubyPackages_3_0.rspec-core
- rubyPackages_3_0.rspec-expectations
- rubyPackages_3_0.rspec-mocks
- rubyPackages_3_0.rspec-support
- rubyPackages_3_0.rubocop-ast
- rubyPackages_3_0.ruby-graphviz
- rubyPackages_3_0.ruby2_keywords
- rubyPackages_3_0.rubyzip
- rubyPackages_3_0.safe_yaml
- rubyPackages_3_0.sassc
- rubyPackages_3_0.semian
- rubyPackages_3_0.sequel
- rubyPackages_3_0.simplecov-html
- rubyPackages_3_0.sinatra
- rubyPackages_3_0.slather
- rubyPackages_3_0.sprockets
- rubyPackages_3_0.sprockets-rails
- rubyPackages_3_0.sqlite3
- rubyPackages_3_0.terminal-table
- rubyPackages_3_0.thor
- rubyPackages_3_0.tilt
- rubyPackages_3_0.tiny_tds
- rubyPackages_3_0.treetop
- rubyPackages_3_0.tzinfo
- rubyPackages_3_0.unf
- rubyPackages_3_0.unf_ext
- rubyPackages_3_0.unicode-display_width
- rubyPackages_3_0.uuid4r
- rubyPackages_3_0.websocket-driver
- rubyPackages_3_0.websocket-extensions
- rubyPackages_3_0.whois
- rubyPackages_3_0.xcodeproj
- rubyPackages_3_0.xctasks
- rubyPackages_3_0.yard
- rubyPackages_3_0.zeitwerk
- rubyPackages_3_0.zookeeper
- ruby_2_7
- ruby_3_0
- sqlint
- tmuxPlugins.jump
- wayback_machine_downloader
- zsteg

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

autoconf is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/interpreters/ruby/default.nix:86:9:
```
   |
86 |         buildInputs = [ autoconf ]
   |         ^
```
- warning: unused-argument

Unused argument: `fetchFromSavannah`.
Near pkgs/development/interpreters/ruby/default.nix:38:31:
```
   |
38 |       , fetchurl, fetchpatch, fetchFromSavannah, fetchFromGitHub
   |                               ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
