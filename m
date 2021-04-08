From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.smartypants: fix src url
Date: Thu, 08 Apr 2021 10:45:59 +0000
Message-ID: <118795.c815658531@nixpkgs.nixlore.dev>
In-Reply-To: <118795@nixpkgs.nixlore.dev>
References: <118795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118795#issuecomment-815658531
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118795` at dc8e2d3e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  645 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- agdaPackages.iowa-stdlib
- aldor
- ams-lv2
- amule
- amuleDaemon
- amuleGui
- ...

  5983 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- R
- SDL_Pango
- SDL_mixer
- abcl
- abcm2ps
- abiword
- ...

  9 packages built successfully:

- asciidoctor
- gi-docgen
- git
- pango (gnome2.pango)
- python38Packages.smartypants
- python38Packages.typogrify
- python39Packages.pelican
- python39Packages.smartypants
- python39Packages.typogrify

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/smartypants/default.nix:23:5:
```
   |
23 |     maintainers = with maintainers; [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 118795` at dc8e2d3e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  572 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- agdaPackages.iowa-stdlib
- ...

  6945 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- OSCAR
- R
- SDL_Pango
- SDL_mixer
- Sylk
- _1password-gui
- ...

  9 packages built successfully:

- asciidoctor
- gi-docgen
- git
- pango (gnome2.pango)
- python38Packages.pelican
- python38Packages.smartypants
- python38Packages.typogrify
- python39Packages.smartypants
- python39Packages.typogrify

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/smartypants/default.nix:23:5:
```
   |
23 |     maintainers = with maintainers; [ ];
   |     ^
```
