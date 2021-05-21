From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rubyPackages: update
Date: Fri, 21 May 2021 09:52:05 +0000
Message-ID: <123880.c845832088@nixpkgs.nixlore.dev>
In-Reply-To: <123880@nixpkgs.nixlore.dev>
References: <123880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123880#issuecomment-845832088
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123880` at 666cc721 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- rubyPackages.gtk2 <https://gist.github.com/7f49f150165352bb5cedda2fbd16c365> (rubyPackages_2_7.gtk2)
- rubyPackages_2_6.gtk2 <https://gist.github.com/bea9ec00029075f830b80a6f94ef470e>
- rubyPackages_3_0.gtk2 <https://gist.github.com/7003d1d3fecd75dc3b91787c9a1012c7>

  222 packages built successfully:

- rubocop (rubyPackages.rubocop ,rubyPackages_2_7.rubocop)
- rubyPackages.actioncable (rubyPackages_2_7.actioncable)
- rubyPackages.actionmailbox (rubyPackages_2_7.actionmailbox)
- rubyPackages.actionmailer (rubyPackages_2_7.actionmailer)
- rubyPackages.actionpack (rubyPackages_2_7.actionpack)
- rubyPackages.actiontext (rubyPackages_2_7.actiontext)
- rubyPackages.actionview (rubyPackages_2_7.actionview)
- rubyPackages.activejob (rubyPackages_2_7.activejob)
- rubyPackages.activemodel (rubyPackages_2_7.activemodel)
- rubyPackages.activerecord (rubyPackages_2_7.activerecord)
- rubyPackages.activestorage (rubyPackages_2_7.activestorage)
- rubyPackages.activesupport (rubyPackages_2_7.activesupport)
- rubyPackages.atk (rubyPackages_2_7.atk)
- rubyPackages.cairo (rubyPackages_2_7.cairo)
- rubyPackages.cairo-gobject (rubyPackages_2_7.cairo-gobject)
- rubyPackages.cocoapods (rubyPackages_2_7.cocoapods)
- rubyPackages.cocoapods-acknowledgements (rubyPackages_2_7.cocoapods-acknowledgements)
- rubyPackages.cocoapods-browser (rubyPackages_2_7.cocoapods-browser)
- rubyPackages.cocoapods-core (rubyPackages_2_7.cocoapods-core)
- rubyPackages.cocoapods-coverage (rubyPackages_2_7.cocoapods-coverage)
- rubyPackages.cocoapods-deploy (rubyPackages_2_7.cocoapods-deploy)
- rubyPackages.cocoapods-disable-podfile-validations (rubyPackages_2_7.cocoapods-disable-podfile-validations)
- rubyPackages.cocoapods-generate (rubyPackages_2_7.cocoapods-generate)
- rubyPackages.cocoapods-git_url_rewriter (rubyPackages_2_7.cocoapods-git_url_rewriter)
- rubyPackages.cocoapods-keys (rubyPackages_2_7.cocoapods-keys)
- rubyPackages.cocoapods-open (rubyPackages_2_7.cocoapods-open)
- rubyPackages.cocoapods-testing (rubyPackages_2_7.cocoapods-testing)
- rubyPackages.cocoapods-try-release-fix (rubyPackages_2_7.cocoapods-try-release-fix)
- rubyPackages.daemons (rubyPackages_2_7.daemons)
- rubyPackages.docile (rubyPackages_2_7.docile)
- rubyPackages.ethon (rubyPackages_2_7.ethon)
- rubyPackages.excon (rubyPackages_2_7.excon)
- rubyPackages.fog-core (rubyPackages_2_7.fog-core)
- rubyPackages.fog-dnsimple (rubyPackages_2_7.fog-dnsimple)
- rubyPackages.fog-json (rubyPackages_2_7.fog-json)
- rubyPackages.gdk_pixbuf2 (rubyPackages_2_7.gdk_pixbuf2)
- rubyPackages.gio2 (rubyPackages_2_7.gio2)
- rubyPackages.glib2 (rubyPackages_2_7.glib2)
- rubyPackages.globalid (rubyPackages_2_7.globalid)
- rubyPackages.gobject-introspection (rubyPackages_2_7.gobject-introspection)
- rubyPackages.gpgme (rubyPackages_2_7.gpgme)
- rubyPackages.jbuilder (rubyPackages_2_7.jbuilder)
- rubyPackages.jekyll (rubyPackages_2_7.jekyll)
- rubyPackages.jekyll-watch (rubyPackages_2_7.jekyll-watch)
- rubyPackages.kramdown-rfc2629 (rubyPackages_2_7.kramdown-rfc2629)
- rubyPackages.listen (rubyPackages_2_7.listen)
- rubyPackages.loofah (rubyPackages_2_7.loofah)
- rubyPackages.mini_portile2 (rubyPackages_2_7.mini_portile2)
- rubyPackages.nokogiri (rubyPackages_2_7.nokogiri)
- rubyPackages.pango (rubyPackages_2_7.pango)
- rubyPackages.parser (rubyPackages_2_7.parser)
- rubyPackages.pry (rubyPackages_2_7.pry)
- rubyPackages.pry-byebug (rubyPackages_2_7.pry-byebug)
- rubyPackages.pry-doc (rubyPackages_2_7.pry-doc)
- rubyPackages.puma (rubyPackages_2_7.puma)
- rubyPackages.rails (rubyPackages_2_7.rails)
- rubyPackages.rails-dom-testing (rubyPackages_2_7.rails-dom-testing)
- rubyPackages.rails-html-sanitizer (rubyPackages_2_7.rails-html-sanitizer)
- rubyPackages.railties (rubyPackages_2_7.railties)
- rubyPackages.rb-fsevent (rubyPackages_2_7.rb-fsevent)
- rubyPackages.red-colors (rubyPackages_2_7.red-colors)
- rubyPackages.rubocop-ast (rubyPackages_2_7.rubocop-ast)
- rubyPackages.rubocop-performance (rubyPackages_2_7.rubocop-performance)
- rubyPackages.ruby-vips (rubyPackages_2_7.ruby-vips)
- rubyPackages.sequel (rubyPackages_2_7.sequel)
- rubyPackages.sequel_pg (rubyPackages_2_7.sequel_pg)
- rubyPackages.simplecov (rubyPackages_2_7.simplecov)
- rubyPackages.simplecov_json_formatter (rubyPackages_2_7.simplecov_json_formatter)
- rubyPackages.slather (rubyPackages_2_7.slather)
- rubyPackages.slop (rubyPackages_2_7.slop)
- rubyPackages.sprockets-rails (rubyPackages_2_7.sprockets-rails)
- rubyPackages.tiny_tds (rubyPackages_2_7.tiny_tds)
- rubyPackages.typhoeus (rubyPackages_2_7.typhoeus)
- rubyPackages.xctasks (rubyPackages_2_7.xctasks)
- rubyPackages_2_6.actioncable
- rubyPackages_2_6.actionmailbox
- rubyPackages_2_6.actionmailer
- rubyPackages_2_6.actionpack
- rubyPackages_2_6.actiontext
- rubyPackages_2_6.actionview
- rubyPackages_2_6.activejob
- rubyPackages_2_6.activemodel
- rubyPackages_2_6.activerecord
- rubyPackages_2_6.activestorage
- rubyPackages_2_6.activesupport
- rubyPackages_2_6.atk
- rubyPackages_2_6.cairo
- rubyPackages_2_6.cairo-gobject
- rubyPackages_2_6.cocoapods
- rubyPackages_2_6.cocoapods-acknowledgements
- rubyPackages_2_6.cocoapods-browser
- rubyPackages_2_6.cocoapods-core
- rubyPackages_2_6.cocoapods-coverage
- rubyPackages_2_6.cocoapods-deploy
- rubyPackages_2_6.cocoapods-disable-podfile-validations
- rubyPackages_2_6.cocoapods-generate
- rubyPackages_2_6.cocoapods-git_url_rewriter
- rubyPackages_2_6.cocoapods-keys
- rubyPackages_2_6.cocoapods-open
- rubyPackages_2_6.cocoapods-testing
- rubyPackages_2_6.cocoapods-try-release-fix
- rubyPackages_2_6.daemons
- rubyPackages_2_6.docile
- rubyPackages_2_6.ethon
- rubyPackages_2_6.excon
- rubyPackages_2_6.fog-core
- rubyPackages_2_6.fog-dnsimple
- rubyPackages_2_6.fog-json
- rubyPackages_2_6.gdk_pixbuf2
- rubyPackages_2_6.gio2
- rubyPackages_2_6.glib2
- rubyPackages_2_6.globalid
- rubyPackages_2_6.gobject-introspection
- rubyPackages_2_6.gpgme
- rubyPackages_2_6.jbuilder
- rubyPackages_2_6.jekyll
- rubyPackages_2_6.jekyll-watch
- rubyPackages_2_6.kramdown-rfc2629
- rubyPackages_2_6.listen
- rubyPackages_2_6.loofah
- rubyPackages_2_6.mini_portile2
- rubyPackages_2_6.nokogiri
- rubyPackages_2_6.pango
- rubyPackages_2_6.parser
- rubyPackages_2_6.pry
- rubyPackages_2_6.pry-byebug
- rubyPackages_2_6.pry-doc
- rubyPackages_2_6.puma
- rubyPackages_2_6.rails
- rubyPackages_2_6.rails-dom-testing
- rubyPackages_2_6.rails-html-sanitizer
- rubyPackages_2_6.railties
- rubyPackages_2_6.rb-fsevent
- rubyPackages_2_6.red-colors
- rubyPackages_2_6.rubocop
- rubyPackages_2_6.rubocop-ast
- rubyPackages_2_6.rubocop-performance
- rubyPackages_2_6.ruby-vips
- rubyPackages_2_6.sequel
- rubyPackages_2_6.sequel_pg
- rubyPackages_2_6.simplecov
- rubyPackages_2_6.simplecov_json_formatter
- rubyPackages_2_6.slather
- rubyPackages_2_6.slop
- rubyPackages_2_6.sprockets-rails
- rubyPackages_2_6.tiny_tds
- rubyPackages_2_6.typhoeus
- rubyPackages_2_6.xctasks
- rubyPackages_3_0.actioncable
- rubyPackages_3_0.actionmailbox
- rubyPackages_3_0.actionmailer
- rubyPackages_3_0.actionpack
- rubyPackages_3_0.actiontext
- rubyPackages_3_0.actionview
- rubyPackages_3_0.activejob
- rubyPackages_3_0.activemodel
- rubyPackages_3_0.activerecord
- rubyPackages_3_0.activestorage
- rubyPackages_3_0.activesupport
- rubyPackages_3_0.atk
- rubyPackages_3_0.cairo
- rubyPackages_3_0.cairo-gobject
- rubyPackages_3_0.cocoapods
- rubyPackages_3_0.cocoapods-acknowledgements
- rubyPackages_3_0.cocoapods-browser
- rubyPackages_3_0.cocoapods-core
- rubyPackages_3_0.cocoapods-coverage
- rubyPackages_3_0.cocoapods-deploy
- rubyPackages_3_0.cocoapods-disable-podfile-validations
- rubyPackages_3_0.cocoapods-generate
- rubyPackages_3_0.cocoapods-git_url_rewriter
- rubyPackages_3_0.cocoapods-keys
- rubyPackages_3_0.cocoapods-open
- rubyPackages_3_0.cocoapods-testing
- rubyPackages_3_0.cocoapods-try-release-fix
- rubyPackages_3_0.daemons
- rubyPackages_3_0.docile
- rubyPackages_3_0.ethon
- rubyPackages_3_0.excon
- rubyPackages_3_0.fog-core
- rubyPackages_3_0.fog-dnsimple
- rubyPackages_3_0.fog-json
- rubyPackages_3_0.gdk_pixbuf2
- rubyPackages_3_0.gio2
- rubyPackages_3_0.glib2
- rubyPackages_3_0.globalid
- rubyPackages_3_0.gobject-introspection
- rubyPackages_3_0.gpgme
- rubyPackages_3_0.jbuilder
- rubyPackages_3_0.jekyll
- rubyPackages_3_0.jekyll-watch
- rubyPackages_3_0.kramdown-rfc2629
- rubyPackages_3_0.listen
- rubyPackages_3_0.loofah
- rubyPackages_3_0.mini_portile2
- rubyPackages_3_0.nokogiri
- rubyPackages_3_0.pango
- rubyPackages_3_0.parser
- rubyPackages_3_0.pry
- rubyPackages_3_0.pry-byebug
- rubyPackages_3_0.pry-doc
- rubyPackages_3_0.puma
- rubyPackages_3_0.rails
- rubyPackages_3_0.rails-dom-testing
- rubyPackages_3_0.rails-html-sanitizer
- rubyPackages_3_0.railties
- rubyPackages_3_0.rb-fsevent
- rubyPackages_3_0.red-colors
- rubyPackages_3_0.rubocop
- rubyPackages_3_0.rubocop-ast
- rubyPackages_3_0.rubocop-performance
- rubyPackages_3_0.ruby-vips
- rubyPackages_3_0.sequel
- rubyPackages_3_0.sequel_pg
- rubyPackages_3_0.simplecov
- rubyPackages_3_0.simplecov_json_formatter
- rubyPackages_3_0.slather
- rubyPackages_3_0.slop
- rubyPackages_3_0.sprockets-rails
- rubyPackages_3_0.tiny_tds
- rubyPackages_3_0.typhoeus
- rubyPackages_3_0.xctasks

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'vips_libname = 'vips'' doesn't match anything in file 'lib/vips.rb'
Near pkgs/top-level/ruby-packages.nix:2244:0:
```
     |
2244 |     version = "2.1.2";
     | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
