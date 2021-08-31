From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.core: remove format -> engine links
Date: Tue, 31 Aug 2021 20:37:33 +0000
Message-ID: <136293.c909616295@nixpkgs.nixlore.dev>
In-Reply-To: <136293@nixpkgs.nixlore.dev>
References: <136293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136293#issuecomment-909616295
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136293` at 0279786d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- asymptote
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.osmosdr
- openems
- polymake
- python38Packages.cnvkit
- python38Packages.fipy
- python38Packages.python-csxcad
- python38Packages.python-openems
- python39Packages.cnvkit
- python39Packages.fipy
- python39Packages.python-csxcad
- python39Packages.python-openems
- spark
- spring
- springLobby

  1 package failed to build:

- gnome.gnome-documents <https://gist.github.com/27a47354b3af8c336d778b1a8ec778e0>

  83 packages skipped due to time constraints:

- R
- adapta-gtk-theme
- afterstep
- alsa-tools
- autofs5
- bibletime
- crowbar
- csound-qt
- cubicsdr
- denemo
- ...

  68 packages built successfully:

- apostrophe
- asciidoc-full
- asciidoc-full-with-plugins
- auctex
- btrbk
- cddlib
- chrome-gnome-shell
- csound
- dblatex
- dblatexFull
- disorderfs
- eureka-editor
- evince (gnome.evince)
- exrdisplay
- faust2csound
- fllog
- flpsed
- fltk (fltk13)
- flwrap
- frescobaldi
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.sushi
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gummi
- rep (kakounePlugins.rep)
- lcalc
- lilypond
- limesuite
- mitscheme
- mitschemeX11
- modem-manager-gui
- ne
- nuweb
- pantheon.elementary-session-settings
- pari
- paulstretch
- perl534Packages.Po4a
- posterazor
- python38Packages.cysignals
- python38Packages.pypandoc
- python38Packages.sphinxcontrib-bayesnet
- python38Packages.sphinxcontrib-tikz
- python39Packages.cysignals
- python39Packages.pypandoc
- python39Packages.sphinxcontrib-bayesnet
- python39Packages.sphinxcontrib-tikz
- rtl_433
- seaview
- soapysdr-with-plugins
- solfege
- texlive.combined.scheme-basic
- texlive.combined.scheme-infraonly
- texlive.combined.scheme-medium
- texlive.combined.scheme-minimal
- texlive.combined.scheme-small
- udiskie
- vimix-gtk-themes
- virtualgl
- virtualglLib
- whitesur-gtk-theme
- xautoclick
- zathura

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 136293` at 0279786d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.osmosdr
- spark

  180 packages skipped due to time constraints:

- R
- adapta-gtk-theme
- afterstep
- alsa-tools
- asymptote
- autofs5
- bibletime
- bumblebee
- crowbar
- csound-qt
- ...

  75 packages built successfully:

- apostrophe
- asciidoc-full
- asciidoc-full-with-plugins
- auctex
- btrbk
- cddlib
- chrome-gnome-shell
- clevis
- csound
- dblatex
- dblatexFull
- disorderfs
- dwarf-therapist (dwarf-fortress-packages.dwarf-therapist)
- dwarf-fortress-packages.dwarf-therapist-original
- evince (gnome.evince)
- exrdisplay
- faust2csound
- flpsed
- fltk (fltk13)
- flwrap
- frescobaldi
- gnome.gnome-books
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.sushi
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gp2c
- hyper-haskell
- rep (kakounePlugins.rep)
- lcalc
- lilypond
- limesuite
- luksmeta
- mitscheme
- mitschemeX11
- modem-manager-gui
- ne
- new-session-manager
- nuweb
- pantheon.elementary-session-settings
- pari
- paulstretch
- perl534Packages.Po4a
- posterazor
- python38Packages.cysignals
- python38Packages.pypandoc
- python38Packages.sphinxcontrib-bayesnet
- python38Packages.sphinxcontrib-tikz
- python39Packages.cysignals
- python39Packages.pypandoc
- python39Packages.sphinxcontrib-bayesnet
- python39Packages.sphinxcontrib-tikz
- seaview
- soapysdr-with-plugins
- solfege
- spring
- springLobby
- tang
- texlive.combined.scheme-basic
- texlive.combined.scheme-infraonly
- texlive.combined.scheme-medium
- texlive.combined.scheme-minimal
- texlive.combined.scheme-small
- udiskie
- vimix-gtk-themes
- virtualglLib
- whitesur-gtk-theme
- xautoclick
- zathura
- zettlr
