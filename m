From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/graphics: replace name with pname&version
Date: Thu, 12 Aug 2021 20:05:35 +0000
Message-ID: <133649.c897931922@nixpkgs.nixlore.dev>
In-Reply-To: <133649@nixpkgs.nixlore.dev>
References: <133649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133649#issuecomment-897931922
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133649` at 63c0bce3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- autotrace
- blastem
- dcraw
- libvmi
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qubes-core-vchan-xen
- spring
- springLobby
- unicap

  4 packages failed to build:

- bicgl <https://gist.github.com/3794c0d7a73f363a98cb990f6151a4fb>
- bicpl <https://gist.github.com/7b59ba11dbfee4edc72a475ddc29820f>
- conglomerate <https://gist.github.com/d2cd41db1f878ff5b71beb26060b4fad>
- oobicpl <https://gist.github.com/7a816c5e5358d15953517d980f9e3c31>

  10 packages skipped due to time constraints:

- adapta-gtk-theme
- alephone
- arx-libertatis
- calligra
- crawl
- crawlTiles
- ezminc
- kstars
- lilypond-with-fonts
- ocrmypdf

  65 packages built successfully:

- algol68g
- arc-theme
- asciidoc-full
- asciidoc-full-with-plugins
- btrbk
- ccache
- ccacheStdenv
- chrome-gnome-shell
- cqrlog
- dblatexFull
- denemo
- diffoscopeMinimal
- disorderfs
- editres
- elementary-xfce-icon-theme
- escrotum
- exiftags
- fgallery
- fped
- frescobaldi
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- groove
- iconConvTools
- icoutils
- jbig2enc
- rep (kakounePlugins.rep)
- keepass
- latex2html
- leela
- lilypond
- mojave-gtk-theme
- mup
- netpbm
- optipng
- pantheon.elementary-session-settings
- pcb
- pfstools
- phosh
- plotutils
- pngcheck
- pngcrush
- pngnq
- pngtoico
- pop-gtk-theme
- protege-distribution
- pstoedit
- sacad
- skribilo
- sng
- solfege
- stm32cubemx
- teeworlds
- transfig
- udiskie
- vimix-gtk-themes
- whitesur-gtk-theme
- xcftools
- xplanet
- yad

  3 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/graphics/escrotum/default.nix:26:0:
```
   |
26 |     description = "Linux screen capture using pygtk, inspired by scrot";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/graphics/jbig2enc/default.nix:28:3:
```
   |
28 |   meta = {
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/graphics/exiftags/default.nix:12:3:
```
   |
12 |   patchPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133649` at 63c0bce3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- autotrace
- blastem
- dcraw
- unicap

  1 package failed to build:

- snapdragon-profiler <https://gist.github.com/e9291dc16f123fa24a086144bb4de82e>

  21 packages skipped due to time constraints:

- adapta-gtk-theme
- arc-theme
- arx-libertatis
- calligra
- crawl
- crawlTiles
- ezminc
- frescobaldi
- image_optim
- kstars
- ...

  89 packages built successfully:

- alephone
- alephone-durandal
- alephone-eternal
- alephone-evil
- alephone-infinity
- alephone-marathon
- alephone-pathways-into-darkness
- alephone-pheonix
- alephone-red
- alephone-rubicon-x
- algol68g
- asciidoc-full
- asciidoc-full-with-plugins
- bicgl
- bicpl
- btrbk
- ccache
- ccacheStdenv
- ccacheWrapper
- chrome-gnome-shell
- clevis
- conglomerate
- cqrlog
- dblatexFull
- denemo
- diffoscope
- diffoscopeMinimal
- disorderfs
- editres
- elementary-xfce-icon-theme
- escrotum
- exiftags
- fgallery
- fped
- ghidra-bin
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- groove
- iconConvTools
- icoutils
- jbig2enc
- rep (kakounePlugins.rep)
- keepass
- latex2html
- leela
- libvmi
- lilypond
- luksmeta
- mojave-gtk-theme
- mpvScripts.convert
- mup
- netpbm
- ocrmypdf
- oobicpl
- optipng
- pantheon.elementary-session-settings
- pcb
- pfstools
- playonlinux
- plotutils
- pngcheck
- pngcrush
- pngnq
- pngout
- pngtoico
- pop-gtk-theme
- protege-distribution
- pstoedit
- qubes-core-vchan-xen
- sacad
- sng
- solfege
- stm32cubemx
- tang
- teeworlds
- transfig
- udiskie
- vimix-gtk-themes
- whitesur-gtk-theme
- xcftools
- xen (xenPackages.xen-vanilla ,xenPackages.xen_4_10-vanilla ,xen_4_10)
- xplanet
- yad

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
