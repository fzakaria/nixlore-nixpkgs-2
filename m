From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpbm: 10.97.4 -> 11.0.0
Date: Sat, 12 Mar 2022 09:12:06 +0000
Message-ID: <163415.r907975813@nixpkgs.nixlore.dev>
In-Reply-To: <163415@nixpkgs.nixlore.dev>
References: <163415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163415#pullrequestreview-907975813
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 163415` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixosTest-test

  5 packages failed to build:

- pfstools
- sage
- sageWithDoc
- spring
- springLobby

  44 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- auto-multiple-choice
- bicgl
- bicpl
- clevis
- conglomerate
- cqrlog
- denemo
- diffoscope
- diffoscopeMinimal
- disorderfs
- ezminc
- fbcat
- fped
- frescobaldi
- img2pdf (python39Packages.img2pdf)
- rep (kakounePlugins.rep)
- kstars
- latex2html
- lilypond
- lilypond-with-fonts
- luksmeta
- mpvScripts.convert
- mup
- netpbm
- ocrmypdf (python39Packages.ocrmypdf)
- oobicpl
- paperless-ng
- pcb
- pdfarranger
- polymake
- protontricks
- pynac
- python310Packages.img2pdf
- python310Packages.ocrmypdf
- singular
- sng
- solfege
- tang
- tests.trivial-builders.references
- udiskie
- xplanet
- yad

---

`pfstools` and `sage` are already failing on master.
`spring` and `springLobby` may be new failures
