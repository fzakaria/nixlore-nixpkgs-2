From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive.combine: improve creation of language files
Date: Sun, 20 Jun 2021 01:03:52 +0000
Message-ID: <127489.c864483320@nixpkgs.nixlore.dev>
In-Reply-To: <127489@nixpkgs.nixlore.dev>
References: <127489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127489#issuecomment-864483320
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127489` at 1d294ea2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- asymptote
- polymake
- python38Packages.cnvkit
- python39Packages.cnvkit
- spark
- spring
- springLobby

  7 packages failed to build:

- R <https://gist.github.com/4e88e318abe0bf1e05adf2107746e189>
- dwarf-fortress-packages.dwarf-therapist-original <https://gist.github.com/ab292d152c4a446f6701c7633d3bbd61>
- haskellPackages.H <https://gist.github.com/483fe3b9ddb078b2b5f6bd1e762f65b4>
- haskellPackages.ihaskell-inline-r <https://gist.github.com/aa6d4eca57d5099e31d672c9ade0cd8c>
- haskellPackages.inline-r <https://gist.github.com/fc89b11d56f91fe3b24db5f9efa4d717>
- mitscheme <https://gist.github.com/2d34fdfff858b28bead009a8dfcc184d>
- mitschemeX11 <https://gist.github.com/a74cd7f3632098204a31c8ab4f67750b>

  36 packages skipped due to time constraints:

- adapta-gtk-theme
- autofs5
- bibletime
- ccache
- ccacheStdenv
- denemo
- digikam
- eclib
- enblend-enfuse
- gfan
- ...

  52 packages built successfully:

- apostrophe
- asciidoc-full
- asciidoc-full-with-plugins
- auctex
- btrbk
- cddlib
- chrome-gnome-shell
- dblatex
- dblatexFull
- disorderfs
- dot2tex (python38Packages.dot2tex)
- eukleides
- frescobaldi
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- rep (kakounePlugins.rep)
- lcalc
- lilypond
- manim
- modem-manager-gui
- ne
- nuweb
- pantheon.elementary-session-settings
- paperwork
- pari
- perl532Packages.Po4a
- python38Packages.cysignals
- python38Packages.pplpy
- python38Packages.pypandoc
- python38Packages.sphinxcontrib-bayesnet
- python38Packages.sphinxcontrib-tikz
- python39Packages.cysignals
- python39Packages.dot2tex
- python39Packages.pplpy
- python39Packages.pypandoc
- python39Packages.sphinxcontrib-bayesnet
- python39Packages.sphinxcontrib-tikz
- solfege
- texlive.combined.scheme-basic
- texlive.combined.scheme-context
- texlive.combined.scheme-full
- texlive.combined.scheme-gust
- texlive.combined.scheme-infraonly
- texlive.combined.scheme-medium
- texlive.combined.scheme-minimal
- texlive.combined.scheme-small
- udiskie

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 127489` at cd96569d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- spark

  49 packages skipped due to time constraints:

- adapta-gtk-theme
- asymptote
- autofs5
- bibletime
- denemo
- digikam
- eclib
- enblend-enfuse
- gfan
- giac
- ...

  67 packages built successfully:

- R
- apostrophe
- asciidoc-full
- asciidoc-full-with-plugins
- auctex
- btrbk
- ccache
- ccacheStdenv
- ccacheWrapper
- cddlib
- chrome-gnome-shell
- clevis
- dblatex
- dblatexFull
- diffoscope
- disorderfs
- dot2tex (python38Packages.dot2tex)
- dwarf-fortress-packages.dwarf-fortress-full
- dwarf-therapist (dwarf-fortress-packages.dwarf-therapist)
- dwarf-fortress-packages.dwarf-therapist-original
- eukleides
- frescobaldi
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gp2c
- haskellPackages.H
- haskellPackages.ihaskell-inline-r
- haskellPackages.inline-r
- rep (kakounePlugins.rep)
- lcalc
- lilypond
- luksmeta
- manim
- modem-manager-gui
- ne
- nuweb
- pantheon.elementary-session-settings
- paperwork
- pari
- perl532Packages.Po4a
- postgresqlPackages.plr (postgresql11Packages.plr)
- python38Packages.cysignals
- python38Packages.pypandoc
- python38Packages.sphinxcontrib-bayesnet
- python38Packages.sphinxcontrib-tikz
- python39Packages.cnvkit
- python39Packages.cysignals
- python39Packages.dot2tex
- python39Packages.pypandoc
- python39Packages.sphinxcontrib-bayesnet
- python39Packages.sphinxcontrib-tikz
- solfege
- tang
- texlive.combined.scheme-basic
- texlive.combined.scheme-context
- texlive.combined.scheme-full
- texlive.combined.scheme-gust
- texlive.combined.scheme-infraonly
- texlive.combined.scheme-medium
- texlive.combined.scheme-minimal
- texlive.combined.scheme-small
- udiskie
- zettlr
