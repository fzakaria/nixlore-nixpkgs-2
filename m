From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciidoc: 9.1.0 -> 10.2.0
Date: Mon, 27 Jun 2022 19:01:08 +0000
Message-ID: <179254.c1167761776@nixpkgs.nixlore.dev>
In-Reply-To: <179254@nixpkgs.nixlore.dev>
References: <179254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179254#issuecomment-1167761776
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fail log I get
```
rick@nixos-asus:~/hobby/nixos-mobile-nixpkgs$ nix build .#pkgsCross.aarch64-multiplatform.asciidoc -L
asciidoc> Sourcing python-remove-tests-dir-hook
asciidoc> Sourcing python-remove-bin-bytecode-hook.sh
asciidoc> Sourcing setuptools-build-hook
asciidoc> Using setuptoolsBuildPhase
asciidoc> Using setuptoolsShellHook
asciidoc> Sourcing pip-install-hook
asciidoc> Using pipInstallPhase
asciidoc> Sourcing python-namespaces-hook
asciidoc> unpacking sources
asciidoc> unpacking source archive /nix/store/mnqvckww4wdfcjl41sk4q18rf8mhrknf-source
asciidoc> source root is source
asciidoc> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/utils.py
asciidoc> patching sources
asciidoc> substituteStream(): WARNING: pattern '00:37:42' doesn't match anything in file 'CHANGELOG.adoc'
asciidoc> substituteStream(): WARNING: pattern '00:37:42' doesn't match anything in file 'tests/data/ascii-ids1-docbook5.xml'
asciidoc> substituteStream(): WARNING: pattern '00:37:42' doesn't match anything in file 'tests/data/ascii-ids1-docbook.xml'
asciidoc> substituteStream(): WARNING: pattern '00:37:42' doesn't match anything in file 'tests/data/deprecated-quotes-docbook5.xml'
asciidoc> substituteStream(): WARNING: pattern '00:37:42' doesn't match anything in file 'tests/data/deprecated-quotes-docbook.xml'
asciidoc> autoreconfPhase
asciidoc> autoreconf: export WARNINGS=
asciidoc> autoreconf: Entering directory '.'
asciidoc> autoreconf: configure.ac: not using Gettext
asciidoc> autoreconf: running: aclocal --force
asciidoc> autoreconf: configure.ac: tracing
asciidoc> autoreconf: configure.ac: not using Libtool
asciidoc> autoreconf: configure.ac: not using Intltool
asciidoc> autoreconf: configure.ac: not using Gtkdoc
asciidoc> autoreconf: running: /nix/store/6iij6rdz26gp3l8zs5iain60zhm1khzi-autoconf-2.71/bin/autoconf --force
asciidoc> autoreconf: configure.ac: not using Autoheader
asciidoc> autoreconf: configure.ac: not using Automake
asciidoc> autoreconf: './install-sh' is updated
asciidoc> autoreconf: Leaving directory '.'
asciidoc> updateAutotoolsGnuConfigScriptsPhase
asciidoc> configuring
asciidoc> configure flags: --prefix=/nix/store/y0yr9hq58d0zwhkk8xv9jhr1pgk6jwsn-asciidoc-10.2.0-aarch64-unknown-linux-gnu --build=x86_64-unknown-linux-gnu --host=aarch64-unknown-linux-gnu
asciidoc> checking for a sed that does not truncate output... /nix/store/fgg690gxg1r98b8x94c5am8wipbp81zi-gnused-4.8/bin/sed
asciidoc> checking whether ln -s works... yes
asciidoc> checking for a BSD-compatible install... /nix/store/78jhi518bs7fw478n8rzwrq0hs9pxh2f-coreutils-9.1/bin/install -c
asciidoc> configure: creating ./config.status
asciidoc> config.status: creating Makefile
asciidoc> building
asciidoc> Executing setuptoolsBuildPhase
asciidoc> running bdist_wheel
asciidoc> running build
asciidoc> running build_py
asciidoc> creating build
asciidoc> creating build/lib
asciidoc> creating build/lib/asciidoc
asciidoc> copying asciidoc/__metadata__.py -> build/lib/asciidoc
asciidoc> copying asciidoc/api.py -> build/lib/asciidoc
asciidoc> copying asciidoc/collections.py -> build/lib/asciidoc
asciidoc> copying asciidoc/__init__.py -> build/lib/asciidoc
asciidoc> copying asciidoc/__main__.py -> build/lib/asciidoc
asciidoc> copying asciidoc/asciidoc.py -> build/lib/asciidoc
asciidoc> copying asciidoc/message.py -> build/lib/asciidoc
asciidoc> copying asciidoc/exceptions.py -> build/lib/asciidoc
asciidoc> copying asciidoc/a2x.py -> build/lib/asciidoc
asciidoc> copying asciidoc/plugin.py -> build/lib/asciidoc
asciidoc> copying asciidoc/attrs.py -> build/lib/asciidoc
asciidoc> copying asciidoc/utils.py -> build/lib/asciidoc
asciidoc> creating build/lib/asciidoc/blocks
asciidoc> copying asciidoc/blocks/__init__.py -> build/lib/asciidoc/blocks
asciidoc> copying asciidoc/blocks/table.py -> build/lib/asciidoc/blocks
asciidoc> running egg_info
asciidoc> creating asciidoc.egg-info
asciidoc> writing asciidoc.egg-info/PKG-INFO
asciidoc> writing dependency_links to asciidoc.egg-info/dependency_links.txt
asciidoc> writing entry points to asciidoc.egg-info/entry_points.txt
asciidoc> writing top-level names to asciidoc.egg-info/top_level.txt
asciidoc> writing manifest file 'asciidoc.egg-info/SOURCES.txt'
asciidoc> reading manifest file 'asciidoc.egg-info/SOURCES.txt'
asciidoc> reading manifest template 'MANIFEST.in'
asciidoc> adding license file 'LICENSE'
asciidoc> writing manifest file 'asciidoc.egg-info/SOURCES.txt'
asciidoc> creating build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/asciidoc.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/docbook45.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/docbook5.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/help.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/html4.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/html5.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-ca.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-cs.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-de.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-el.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-en.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-es.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-fi.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-fr.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-hu.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-id.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-it.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-ja.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-nl.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-pl.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-pt-BR.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-ro.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-ru.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-sv.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-uk.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/lang-zh-CN.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/latex.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/slidy.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/text.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/xhtml11-quirks.conf -> build/lib/asciidoc/resources
asciidoc> copying asciidoc/resources/xhtml11.conf -> build/lib/asciidoc/resources
asciidoc> creating build/lib/asciidoc/resources/dblatex
asciidoc> copying asciidoc/resources/dblatex/asciidoc-dblatex.sty -> build/lib/asciidoc/resources/dblatex
asciidoc> copying asciidoc/resources/dblatex/asciidoc-dblatex.xsl -> build/lib/asciidoc/resources/dblatex
asciidoc> copying asciidoc/resources/dblatex/dblatex-readme.txt -> build/lib/asciidoc/resources/dblatex
asciidoc> creating build/lib/asciidoc/resources/docbook-xsl
asciidoc> copying asciidoc/resources/docbook-xsl/asciidoc-docbook-xsl.txt -> build/lib/asciidoc/resources/docbook-xsl
asciidoc> copying asciidoc/resources/docbook-xsl/chunked.xsl -> build/lib/asciidoc/resources/docbook-xsl
asciidoc> copying asciidoc/resources/docbook-xsl/common.xsl -> build/lib/asciidoc/resources/docbook-xsl
asciidoc> copying asciidoc/resources/docbook-xsl/epub.xsl -> build/lib/asciidoc/resources/docbook-xsl
asciidoc> copying asciidoc/resources/docbook-xsl/fo.xsl -> build/lib/asciidoc/resources/docbook-xsl
asciidoc> copying asciidoc/resources/docbook-xsl/htmlhelp.xsl -> build/lib/asciidoc/resources/docbook-xsl
asciidoc> copying asciidoc/resources/docbook-xsl/manpage.xsl -> build/lib/asciidoc/resources/docbook-xsl
asciidoc> copying asciidoc/resources/docbook-xsl/text.xsl -> build/lib/asciidoc/resources/docbook-xsl
asciidoc> copying asciidoc/resources/docbook-xsl/xhtml.xsl -> build/lib/asciidoc/resources/docbook-xsl
asciidoc> creating build/lib/asciidoc/resources/filters
asciidoc> copying asciidoc/resources/filters/unwraplatex.py -> build/lib/asciidoc/resources/filters
asciidoc> creating build/lib/asciidoc/resources/filters/code
asciidoc> copying asciidoc/resources/filters/code/code-filter-readme.txt -> build/lib/asciidoc/resources/filters/code
asciidoc> copying asciidoc/resources/filters/code/code-filter-test.txt -> build/lib/asciidoc/resources/filters/code
asciidoc> copying asciidoc/resources/filters/code/code-filter.conf -> build/lib/asciidoc/resources/filters/code
asciidoc> copying asciidoc/resources/filters/code/code-filter.py -> build/lib/asciidoc/resources/filters/code
asciidoc> creating build/lib/asciidoc/resources/filters/graphviz
asciidoc> copying asciidoc/resources/filters/graphviz/asciidoc-graphviz-sample.txt -> build/lib/asciidoc/resources/filters/graphviz
asciidoc> copying asciidoc/resources/filters/graphviz/graphviz-filter.conf -> build/lib/asciidoc/resources/filters/graphviz
asciidoc> copying asciidoc/resources/filters/graphviz/graphviz2png.py -> build/lib/asciidoc/resources/filters/graphviz
asciidoc> creating build/lib/asciidoc/resources/filters/latex
asciidoc> copying asciidoc/resources/filters/latex/latex-filter.conf -> build/lib/asciidoc/resources/filters/latex
asciidoc> copying asciidoc/resources/filters/latex/latex2img.py -> build/lib/asciidoc/resources/filters/latex
asciidoc> creating build/lib/asciidoc/resources/filters/music
asciidoc> copying asciidoc/resources/filters/music/music-filter-test.txt -> build/lib/asciidoc/resources/filters/music
asciidoc> copying asciidoc/resources/filters/music/music-filter.conf -> build/lib/asciidoc/resources/filters/music
asciidoc> copying asciidoc/resources/filters/music/music2png.py -> build/lib/asciidoc/resources/filters/music
asciidoc> creating build/lib/asciidoc/resources/filters/source
asciidoc> copying asciidoc/resources/filters/source/source-highlight-filter-test.txt -> build/lib/asciidoc/resources/filters/source
asciidoc> copying asciidoc/resources/filters/source/source-highlight-filter.conf -> build/lib/asciidoc/resources/filters/source
asciidoc> creating build/lib/asciidoc/resources/icons
asciidoc> copying asciidoc/resources/icons/caution.png -> build/lib/asciidoc/resources/icons
asciidoc> copying asciidoc/resources/icons/example.png -> build/lib/asciidoc/resources/icons
asciidoc> copying asciidoc/resources/icons/home.png -> build/lib/asciidoc/resources/icons
asciidoc> copying asciidoc/resources/icons/important.png -> build/lib/asciidoc/resources/icons
asciidoc> copying asciidoc/resources/icons/next.png -> build/lib/asciidoc/resources/icons
asciidoc> copying asciidoc/resources/icons/note.png -> build/lib/asciidoc/resources/icons
asciidoc> copying asciidoc/resources/icons/prev.png -> build/lib/asciidoc/resources/icons
asciidoc> copying asciidoc/resources/icons/tip.png -> build/lib/asciidoc/resources/icons
asciidoc> copying asciidoc/resources/icons/up.png -> build/lib/asciidoc/resources/icons
asciidoc> copying asciidoc/resources/icons/warning.png -> build/lib/asciidoc/resources/icons
asciidoc> creating build/lib/asciidoc/resources/icons/callouts
asciidoc> copying asciidoc/resources/icons/callouts/1.png -> build/lib/asciidoc/resources/icons/callouts
asciidoc> copying asciidoc/resources/icons/callouts/10.png -> build/lib/asciidoc/resources/icons/callouts
asciidoc> copying asciidoc/resources/icons/callouts/11.png -> build/lib/asciidoc/resources/icons/callouts
asciidoc> copying asciidoc/resources/icons/callouts/12.png -> build/lib/asciidoc/resources/icons/callouts
asciidoc> copying asciidoc/resources/icons/callouts/13.png -> build/lib/asciidoc/resources/icons/callouts
asciidoc> copying asciidoc/resources/icons/callouts/14.png -> build/lib/asciidoc/resources/icons/callouts
asciidoc> copying asciidoc/resources/icons/callouts/15.png -> build/lib/asciidoc/resources/icons/callouts
asciidoc> copying asciidoc/resources/icons/callouts/2.png -> build/lib/asciidoc/resources/icons/callouts
asciidoc> copying asciidoc/resources/icons/callouts/3.png -> build/lib/asciidoc/resources/icons/callouts
asciidoc> copying asciidoc/resources/icons/callouts/4.png -> build/lib/asciidoc/resources/icons/callouts
asciidoc> copying asciidoc/resources/icons/callouts/5.png -> build/lib/asciidoc/resources/icons/callouts
asciidoc> copying asciidoc/resources/icons/callouts/6.png -> build/lib/asciidoc/resources/icons/callouts
asciidoc> copying asciidoc/resources/icons/callouts/7.png -> build/lib/asciidoc/resources/icons/callouts
asciidoc> copying asciidoc/resources/icons/callouts/8.png -> build/lib/asciidoc/resources/icons/callouts
asciidoc> copying asciidoc/resources/icons/callouts/9.png -> build/lib/asciidoc/resources/icons/callouts
asciidoc> creating build/lib/asciidoc/resources/javascripts
asciidoc> copying asciidoc/resources/javascripts/ASCIIMathML.js -> build/lib/asciidoc/resources/javascripts
asciidoc> copying asciidoc/resources/javascripts/LaTeXMathML.js -> build/lib/asciidoc/resources/javascripts
asciidoc> copying asciidoc/resources/javascripts/asciidoc.js -> build/lib/asciidoc/resources/javascripts
asciidoc> copying asciidoc/resources/javascripts/slidy.js -> build/lib/asciidoc/resources/javascripts
asciidoc> copying asciidoc/resources/javascripts/toc.js -> build/lib/asciidoc/resources/javascripts
asciidoc> creating build/lib/asciidoc/resources/stylesheets
asciidoc> copying asciidoc/resources/stylesheets/asciidoc.css -> build/lib/asciidoc/resources/stylesheets
asciidoc> copying asciidoc/resources/stylesheets/docbook-xsl.css -> build/lib/asciidoc/resources/stylesheets
asciidoc> copying asciidoc/resources/stylesheets/pygments.css -> build/lib/asciidoc/resources/stylesheets
asciidoc> copying asciidoc/resources/stylesheets/slidy.css -> build/lib/asciidoc/resources/stylesheets
asciidoc> copying asciidoc/resources/stylesheets/toc2.css -> build/lib/asciidoc/resources/stylesheets
asciidoc> copying asciidoc/resources/stylesheets/xhtml11-quirks.css -> build/lib/asciidoc/resources/stylesheets
asciidoc> creating build/lib/asciidoc/resources/themes
asciidoc> creating build/lib/asciidoc/resources/themes/flask
asciidoc> copying asciidoc/resources/themes/flask/flask.css -> build/lib/asciidoc/resources/themes/flask
asciidoc> creating build/lib/asciidoc/resources/themes/volnitsky
asciidoc> copying asciidoc/resources/themes/volnitsky/volnitsky.css -> build/lib/asciidoc/resources/themes/volnitsky
asciidoc> /nix/store/2nvsyjhyg74af3g7dg4ghzmnd2844mj2-python3.10-setuptools-61.2.0/lib/python3.10/site-packages/setuptools/command/install.py:34: SetuptoolsDeprecationWarning: setup.py install is deprecated. Use build and pip and other standards-based tools.
asciidoc>   warnings.warn(
asciidoc> installing to build/bdist.linux-aarch64/wheel
asciidoc> running install
asciidoc> running install_lib
asciidoc> creating build/bdist.linux-aarch64
asciidoc> creating build/bdist.linux-aarch64/wheel
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc/resources/javascripts
asciidoc> copying build/lib/asciidoc/resources/javascripts/slidy.js -> build/bdist.linux-aarch64/wheel/asciidoc/resources/javascripts
asciidoc> copying build/lib/asciidoc/resources/javascripts/toc.js -> build/bdist.linux-aarch64/wheel/asciidoc/resources/javascripts
asciidoc> copying build/lib/asciidoc/resources/javascripts/ASCIIMathML.js -> build/bdist.linux-aarch64/wheel/asciidoc/resources/javascripts
asciidoc> copying build/lib/asciidoc/resources/javascripts/LaTeXMathML.js -> build/bdist.linux-aarch64/wheel/asciidoc/resources/javascripts
asciidoc> copying build/lib/asciidoc/resources/javascripts/asciidoc.js -> build/bdist.linux-aarch64/wheel/asciidoc/resources/javascripts
asciidoc> copying build/lib/asciidoc/resources/lang-hu.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/lang-uk.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/lang-sv.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/lang-pt-BR.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/text.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/lang-fi.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/xhtml11-quirks.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/lang-nl.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/lang-it.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/lang-ca.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/lang-id.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/html4.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc/resources/stylesheets
asciidoc> copying build/lib/asciidoc/resources/stylesheets/pygments.css -> build/bdist.linux-aarch64/wheel/asciidoc/resources/stylesheets
asciidoc> copying build/lib/asciidoc/resources/stylesheets/docbook-xsl.css -> build/bdist.linux-aarch64/wheel/asciidoc/resources/stylesheets
asciidoc> copying build/lib/asciidoc/resources/stylesheets/asciidoc.css -> build/bdist.linux-aarch64/wheel/asciidoc/resources/stylesheets
asciidoc> copying build/lib/asciidoc/resources/stylesheets/xhtml11-quirks.css -> build/bdist.linux-aarch64/wheel/asciidoc/resources/stylesheets
asciidoc> copying build/lib/asciidoc/resources/stylesheets/slidy.css -> build/bdist.linux-aarch64/wheel/asciidoc/resources/stylesheets
asciidoc> copying build/lib/asciidoc/resources/stylesheets/toc2.css -> build/bdist.linux-aarch64/wheel/asciidoc/resources/stylesheets
asciidoc> copying build/lib/asciidoc/resources/lang-fr.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/html5.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/lang-de.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/xhtml11.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/asciidoc.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc/resources/icons
asciidoc> copying build/lib/asciidoc/resources/icons/up.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc/resources/icons/callouts
asciidoc> copying build/lib/asciidoc/resources/icons/callouts/3.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons/callouts
asciidoc> copying build/lib/asciidoc/resources/icons/callouts/14.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons/callouts
asciidoc> copying build/lib/asciidoc/resources/icons/callouts/2.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons/callouts
asciidoc> copying build/lib/asciidoc/resources/icons/callouts/1.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons/callouts
asciidoc> copying build/lib/asciidoc/resources/icons/callouts/6.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons/callouts
asciidoc> copying build/lib/asciidoc/resources/icons/callouts/11.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons/callouts
asciidoc> copying build/lib/asciidoc/resources/icons/callouts/10.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons/callouts
asciidoc> copying build/lib/asciidoc/resources/icons/callouts/7.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons/callouts
asciidoc> copying build/lib/asciidoc/resources/icons/callouts/12.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons/callouts
asciidoc> copying build/lib/asciidoc/resources/icons/callouts/9.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons/callouts
asciidoc> copying build/lib/asciidoc/resources/icons/callouts/8.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons/callouts
asciidoc> copying build/lib/asciidoc/resources/icons/callouts/13.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons/callouts
asciidoc> copying build/lib/asciidoc/resources/icons/callouts/15.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons/callouts
asciidoc> copying build/lib/asciidoc/resources/icons/callouts/4.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons/callouts
asciidoc> copying build/lib/asciidoc/resources/icons/callouts/5.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons/callouts
asciidoc> copying build/lib/asciidoc/resources/icons/prev.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons
asciidoc> copying build/lib/asciidoc/resources/icons/caution.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons
asciidoc> copying build/lib/asciidoc/resources/icons/important.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons
asciidoc> copying build/lib/asciidoc/resources/icons/example.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons
asciidoc> copying build/lib/asciidoc/resources/icons/warning.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons
asciidoc> copying build/lib/asciidoc/resources/icons/note.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons
asciidoc> copying build/lib/asciidoc/resources/icons/tip.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons
asciidoc> copying build/lib/asciidoc/resources/icons/next.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons
asciidoc> copying build/lib/asciidoc/resources/icons/home.png -> build/bdist.linux-aarch64/wheel/asciidoc/resources/icons
asciidoc> copying build/lib/asciidoc/resources/help.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/lang-el.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/lang-en.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/lang-cs.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/lang-zh-CN.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc/resources/dblatex
asciidoc> copying build/lib/asciidoc/resources/dblatex/asciidoc-dblatex.xsl -> build/bdist.linux-aarch64/wheel/asciidoc/resources/dblatex
asciidoc> copying build/lib/asciidoc/resources/dblatex/dblatex-readme.txt -> build/bdist.linux-aarch64/wheel/asciidoc/resources/dblatex
asciidoc> copying build/lib/asciidoc/resources/dblatex/asciidoc-dblatex.sty -> build/bdist.linux-aarch64/wheel/asciidoc/resources/dblatex
asciidoc> copying build/lib/asciidoc/resources/lang-ru.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc/resources/docbook-xsl
asciidoc> copying build/lib/asciidoc/resources/docbook-xsl/epub.xsl -> build/bdist.linux-aarch64/wheel/asciidoc/resources/docbook-xsl
asciidoc> copying build/lib/asciidoc/resources/docbook-xsl/xhtml.xsl -> build/bdist.linux-aarch64/wheel/asciidoc/resources/docbook-xsl
asciidoc> copying build/lib/asciidoc/resources/docbook-xsl/htmlhelp.xsl -> build/bdist.linux-aarch64/wheel/asciidoc/resources/docbook-xsl
asciidoc> copying build/lib/asciidoc/resources/docbook-xsl/text.xsl -> build/bdist.linux-aarch64/wheel/asciidoc/resources/docbook-xsl
asciidoc> copying build/lib/asciidoc/resources/docbook-xsl/fo.xsl -> build/bdist.linux-aarch64/wheel/asciidoc/resources/docbook-xsl
asciidoc> copying build/lib/asciidoc/resources/docbook-xsl/chunked.xsl -> build/bdist.linux-aarch64/wheel/asciidoc/resources/docbook-xsl
asciidoc> copying build/lib/asciidoc/resources/docbook-xsl/common.xsl -> build/bdist.linux-aarch64/wheel/asciidoc/resources/docbook-xsl
asciidoc> copying build/lib/asciidoc/resources/docbook-xsl/asciidoc-docbook-xsl.txt -> build/bdist.linux-aarch64/wheel/asciidoc/resources/docbook-xsl
asciidoc> copying build/lib/asciidoc/resources/docbook-xsl/manpage.xsl -> build/bdist.linux-aarch64/wheel/asciidoc/resources/docbook-xsl
asciidoc> copying build/lib/asciidoc/resources/lang-es.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc/resources/themes
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc/resources/themes/flask
asciidoc> copying build/lib/asciidoc/resources/themes/flask/flask.css -> build/bdist.linux-aarch64/wheel/asciidoc/resources/themes/flask
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc/resources/themes/volnitsky
asciidoc> copying build/lib/asciidoc/resources/themes/volnitsky/volnitsky.css -> build/bdist.linux-aarch64/wheel/asciidoc/resources/themes/volnitsky
asciidoc> copying build/lib/asciidoc/resources/docbook5.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/slidy.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc/resources/filters
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/code
asciidoc> copying build/lib/asciidoc/resources/filters/code/code-filter-readme.txt -> build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/code
asciidoc> copying build/lib/asciidoc/resources/filters/code/code-filter.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/code
asciidoc> copying build/lib/asciidoc/resources/filters/code/code-filter.py -> build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/code
asciidoc> copying build/lib/asciidoc/resources/filters/code/code-filter-test.txt -> build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/code
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/latex
asciidoc> copying build/lib/asciidoc/resources/filters/latex/latex-filter.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/latex
asciidoc> copying build/lib/asciidoc/resources/filters/latex/latex2img.py -> build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/latex
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/music
asciidoc> copying build/lib/asciidoc/resources/filters/music/music-filter-test.txt -> build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/music
asciidoc> copying build/lib/asciidoc/resources/filters/music/music2png.py -> build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/music
asciidoc> copying build/lib/asciidoc/resources/filters/music/music-filter.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/music
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/source
asciidoc> copying build/lib/asciidoc/resources/filters/source/source-highlight-filter.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/source
asciidoc> copying build/lib/asciidoc/resources/filters/source/source-highlight-filter-test.txt -> build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/source
asciidoc> copying build/lib/asciidoc/resources/filters/unwraplatex.py -> build/bdist.linux-aarch64/wheel/asciidoc/resources/filters
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/graphviz
asciidoc> copying build/lib/asciidoc/resources/filters/graphviz/graphviz2png.py -> build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/graphviz
asciidoc> copying build/lib/asciidoc/resources/filters/graphviz/asciidoc-graphviz-sample.txt -> build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/graphviz
asciidoc> copying build/lib/asciidoc/resources/filters/graphviz/graphviz-filter.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources/filters/graphviz
asciidoc> copying build/lib/asciidoc/resources/lang-ro.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/lang-pl.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/lang-ja.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/docbook45.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/resources/latex.conf -> build/bdist.linux-aarch64/wheel/asciidoc/resources
asciidoc> copying build/lib/asciidoc/__metadata__.py -> build/bdist.linux-aarch64/wheel/asciidoc
asciidoc> copying build/lib/asciidoc/api.py -> build/bdist.linux-aarch64/wheel/asciidoc
asciidoc> copying build/lib/asciidoc/collections.py -> build/bdist.linux-aarch64/wheel/asciidoc
asciidoc> copying build/lib/asciidoc/__init__.py -> build/bdist.linux-aarch64/wheel/asciidoc
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc/blocks
asciidoc> copying build/lib/asciidoc/blocks/__init__.py -> build/bdist.linux-aarch64/wheel/asciidoc/blocks
asciidoc> copying build/lib/asciidoc/blocks/table.py -> build/bdist.linux-aarch64/wheel/asciidoc/blocks
asciidoc> copying build/lib/asciidoc/__main__.py -> build/bdist.linux-aarch64/wheel/asciidoc
asciidoc> copying build/lib/asciidoc/asciidoc.py -> build/bdist.linux-aarch64/wheel/asciidoc
asciidoc> copying build/lib/asciidoc/message.py -> build/bdist.linux-aarch64/wheel/asciidoc
asciidoc> copying build/lib/asciidoc/exceptions.py -> build/bdist.linux-aarch64/wheel/asciidoc
asciidoc> copying build/lib/asciidoc/a2x.py -> build/bdist.linux-aarch64/wheel/asciidoc
asciidoc> copying build/lib/asciidoc/plugin.py -> build/bdist.linux-aarch64/wheel/asciidoc
asciidoc> copying build/lib/asciidoc/attrs.py -> build/bdist.linux-aarch64/wheel/asciidoc
asciidoc> copying build/lib/asciidoc/utils.py -> build/bdist.linux-aarch64/wheel/asciidoc
asciidoc> running install_egg_info
asciidoc> Copying asciidoc.egg-info to build/bdist.linux-aarch64/wheel/asciidoc-10.2.0-py3.10.egg-info
asciidoc> running install_scripts
asciidoc> adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
asciidoc> creating build/bdist.linux-aarch64/wheel/asciidoc-10.2.0.dist-info/WHEEL
asciidoc> creating 'dist/asciidoc-10.2.0-py3-none-any.whl' and adding 'build/bdist.linux-aarch64/wheel' to it
asciidoc> adding 'asciidoc/__init__.py'
asciidoc> adding 'asciidoc/__main__.py'
asciidoc> adding 'asciidoc/__metadata__.py'
asciidoc> adding 'asciidoc/a2x.py'
asciidoc> adding 'asciidoc/api.py'
asciidoc> adding 'asciidoc/asciidoc.py'
asciidoc> adding 'asciidoc/attrs.py'
asciidoc> adding 'asciidoc/collections.py'
asciidoc> adding 'asciidoc/exceptions.py'
asciidoc> adding 'asciidoc/message.py'
asciidoc> adding 'asciidoc/plugin.py'
asciidoc> adding 'asciidoc/utils.py'
asciidoc> adding 'asciidoc/blocks/__init__.py'
asciidoc> adding 'asciidoc/blocks/table.py'
asciidoc> adding 'asciidoc/resources/asciidoc.conf'
asciidoc> adding 'asciidoc/resources/docbook45.conf'
asciidoc> adding 'asciidoc/resources/docbook5.conf'
asciidoc> adding 'asciidoc/resources/help.conf'
asciidoc> adding 'asciidoc/resources/html4.conf'
asciidoc> adding 'asciidoc/resources/html5.conf'
asciidoc> adding 'asciidoc/resources/lang-ca.conf'
asciidoc> adding 'asciidoc/resources/lang-cs.conf'
asciidoc> adding 'asciidoc/resources/lang-de.conf'
asciidoc> adding 'asciidoc/resources/lang-el.conf'
asciidoc> adding 'asciidoc/resources/lang-en.conf'
asciidoc> adding 'asciidoc/resources/lang-es.conf'
asciidoc> adding 'asciidoc/resources/lang-fi.conf'
asciidoc> adding 'asciidoc/resources/lang-fr.conf'
asciidoc> adding 'asciidoc/resources/lang-hu.conf'
asciidoc> adding 'asciidoc/resources/lang-id.conf'
asciidoc> adding 'asciidoc/resources/lang-it.conf'
asciidoc> adding 'asciidoc/resources/lang-ja.conf'
asciidoc> adding 'asciidoc/resources/lang-nl.conf'
asciidoc> adding 'asciidoc/resources/lang-pl.conf'
asciidoc> adding 'asciidoc/resources/lang-pt-BR.conf'
asciidoc> adding 'asciidoc/resources/lang-ro.conf'
asciidoc> adding 'asciidoc/resources/lang-ru.conf'
asciidoc> adding 'asciidoc/resources/lang-sv.conf'
asciidoc> adding 'asciidoc/resources/lang-uk.conf'
asciidoc> adding 'asciidoc/resources/lang-zh-CN.conf'
asciidoc> adding 'asciidoc/resources/latex.conf'
asciidoc> adding 'asciidoc/resources/slidy.conf'
asciidoc> adding 'asciidoc/resources/text.conf'
asciidoc> adding 'asciidoc/resources/xhtml11-quirks.conf'
asciidoc> adding 'asciidoc/resources/xhtml11.conf'
asciidoc> adding 'asciidoc/resources/dblatex/asciidoc-dblatex.sty'
asciidoc> adding 'asciidoc/resources/dblatex/asciidoc-dblatex.xsl'
asciidoc> adding 'asciidoc/resources/dblatex/dblatex-readme.txt'
asciidoc> adding 'asciidoc/resources/docbook-xsl/asciidoc-docbook-xsl.txt'
asciidoc> adding 'asciidoc/resources/docbook-xsl/chunked.xsl'
asciidoc> adding 'asciidoc/resources/docbook-xsl/common.xsl'
asciidoc> adding 'asciidoc/resources/docbook-xsl/epub.xsl'
asciidoc> adding 'asciidoc/resources/docbook-xsl/fo.xsl'
asciidoc> adding 'asciidoc/resources/docbook-xsl/htmlhelp.xsl'
asciidoc> adding 'asciidoc/resources/docbook-xsl/manpage.xsl'
asciidoc> adding 'asciidoc/resources/docbook-xsl/text.xsl'
asciidoc> adding 'asciidoc/resources/docbook-xsl/xhtml.xsl'
asciidoc> adding 'asciidoc/resources/filters/unwraplatex.py'
asciidoc> adding 'asciidoc/resources/filters/code/code-filter-readme.txt'
asciidoc> adding 'asciidoc/resources/filters/code/code-filter-test.txt'
asciidoc> adding 'asciidoc/resources/filters/code/code-filter.conf'
asciidoc> adding 'asciidoc/resources/filters/code/code-filter.py'
asciidoc> adding 'asciidoc/resources/filters/graphviz/asciidoc-graphviz-sample.txt'
asciidoc> adding 'asciidoc/resources/filters/graphviz/graphviz-filter.conf'
asciidoc> adding 'asciidoc/resources/filters/graphviz/graphviz2png.py'
asciidoc> adding 'asciidoc/resources/filters/latex/latex-filter.conf'
asciidoc> adding 'asciidoc/resources/filters/latex/latex2img.py'
asciidoc> adding 'asciidoc/resources/filters/music/music-filter-test.txt'
asciidoc> adding 'asciidoc/resources/filters/music/music-filter.conf'
asciidoc> adding 'asciidoc/resources/filters/music/music2png.py'
asciidoc> adding 'asciidoc/resources/filters/source/source-highlight-filter-test.txt'
asciidoc> adding 'asciidoc/resources/filters/source/source-highlight-filter.conf'
asciidoc> adding 'asciidoc/resources/icons/caution.png'
asciidoc> adding 'asciidoc/resources/icons/example.png'
asciidoc> adding 'asciidoc/resources/icons/home.png'
asciidoc> adding 'asciidoc/resources/icons/important.png'
asciidoc> adding 'asciidoc/resources/icons/next.png'
asciidoc> adding 'asciidoc/resources/icons/note.png'
asciidoc> adding 'asciidoc/resources/icons/prev.png'
asciidoc> adding 'asciidoc/resources/icons/tip.png'
asciidoc> adding 'asciidoc/resources/icons/up.png'
asciidoc> adding 'asciidoc/resources/icons/warning.png'
asciidoc> adding 'asciidoc/resources/icons/callouts/1.png'
asciidoc> adding 'asciidoc/resources/icons/callouts/10.png'
asciidoc> adding 'asciidoc/resources/icons/callouts/11.png'
asciidoc> adding 'asciidoc/resources/icons/callouts/12.png'
asciidoc> adding 'asciidoc/resources/icons/callouts/13.png'
asciidoc> adding 'asciidoc/resources/icons/callouts/14.png'
asciidoc> adding 'asciidoc/resources/icons/callouts/15.png'
asciidoc> adding 'asciidoc/resources/icons/callouts/2.png'
asciidoc> adding 'asciidoc/resources/icons/callouts/3.png'
asciidoc> adding 'asciidoc/resources/icons/callouts/4.png'
asciidoc> adding 'asciidoc/resources/icons/callouts/5.png'
asciidoc> adding 'asciidoc/resources/icons/callouts/6.png'
asciidoc> adding 'asciidoc/resources/icons/callouts/7.png'
asciidoc> adding 'asciidoc/resources/icons/callouts/8.png'
asciidoc> adding 'asciidoc/resources/icons/callouts/9.png'
asciidoc> adding 'asciidoc/resources/javascripts/ASCIIMathML.js'
asciidoc> adding 'asciidoc/resources/javascripts/LaTeXMathML.js'
asciidoc> adding 'asciidoc/resources/javascripts/asciidoc.js'
asciidoc> adding 'asciidoc/resources/javascripts/slidy.js'
asciidoc> adding 'asciidoc/resources/javascripts/toc.js'
asciidoc> adding 'asciidoc/resources/stylesheets/asciidoc.css'
asciidoc> adding 'asciidoc/resources/stylesheets/docbook-xsl.css'
asciidoc> adding 'asciidoc/resources/stylesheets/pygments.css'
asciidoc> adding 'asciidoc/resources/stylesheets/slidy.css'
asciidoc> adding 'asciidoc/resources/stylesheets/toc2.css'
asciidoc> adding 'asciidoc/resources/stylesheets/xhtml11-quirks.css'
asciidoc> adding 'asciidoc/resources/themes/flask/flask.css'
asciidoc> adding 'asciidoc/resources/themes/volnitsky/volnitsky.css'
asciidoc> adding 'asciidoc-10.2.0.dist-info/LICENSE'
asciidoc> adding 'asciidoc-10.2.0.dist-info/METADATA'
asciidoc> adding 'asciidoc-10.2.0.dist-info/WHEEL'
asciidoc> adding 'asciidoc-10.2.0.dist-info/entry_points.txt'
asciidoc> adding 'asciidoc-10.2.0.dist-info/top_level.txt'
asciidoc> adding 'asciidoc-10.2.0.dist-info/RECORD'
asciidoc> removing build/bdist.linux-aarch64/wheel
asciidoc> python3 -m asciidoc.a2x -f manpage doc/asciidoc.1.txt
asciidoc> make: python3: No such file or directory
asciidoc> make: *** [Makefile:56: doc/asciidoc.1] Error 127
```
For commit c54662430287d0f8d3fc99dea90cbbe05992f8cd on this branch.

I'm really not sure what's happening, when I add `echo $(command -v python3)` it prints `/nix/store/yifzdr7gdhcv5v6d578y3s62zpyd80sc-python3-aarch64-unknown-linux-gnu-3.10.4/bin/python3` (which is the incorrect python3, but it's at least _present_, I'd say...).
