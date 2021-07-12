From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Move makeWrapper to nativeBuildInputs for some packages
Date: Mon, 12 Jul 2021 22:13:43 +0000
Message-ID: <130044.c878632893@nixpkgs.nixlore.dev>
In-Reply-To: <130044@nixpkgs.nixlore.dev>
References: <130044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130044#issuecomment-878632893
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130044` at 94ebbb26 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- spark

  53 packages skipped due to time constraints:

- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- asymptote
- autofs5
- bibletime
- denemo
- digikam
- dwarf-fortress-packages.dwarf-fortress-full
- eclib
- enblend-enfuse
- ...

  72 packages built successfully:

- R
- apostrophe
- asciidoc-full
- asciidoc-full-with-plugins
- auctex
- brasero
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
- dwarf-therapist (dwarf-fortress-packages.dwarf-therapist)
- dwarf-fortress-packages.dwarf-therapist-original
- flare
- freeplane
- frescobaldi
- gawk-with-extensions
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gp2c
- iortcw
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
- python38Packages.cnvkit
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
- sound-juicer
- tang
- texlive.combined.scheme-basic
- texlive.combined.scheme-context
- texlive.combined.scheme-full
- texlive.combined.scheme-gust
- texlive.combined.scheme-infraonly
- texlive.combined.scheme-medium
- texlive.combined.scheme-minimal
- texlive.combined.scheme-small
- uchess
- udiskie
- variety
- zeroad
- zettlr

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/misc/freeplane/default.nix:1:16:
```
  |
1 | { stdenv, lib, fetchpatch, fetchFromGitHub, makeWrapper, writeText, runtimeShell, jdk11, perl, gradle_5, which }:
  |                ^
```
- warning: unused-argument

Unused argument: `runtimeShell`.
Near pkgs/applications/misc/freeplane/default.nix:1:69:
```
  |
1 | { stdenv, lib, fetchpatch, fetchFromGitHub, makeWrapper, writeText, runtimeShell, jdk11, perl, gradle_5, which }:
  |                                                                     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/freeplane/default.nix:91:3:
```
   |
91 |   buildPhase = ''
   |   ^
```
