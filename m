From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.05] cherrytree: 0.39.4 -> 0.99.37
Date: Mon, 21 Jun 2021 20:56:33 +0000
Message-ID: <127714.c865338259@nixpkgs.nixlore.dev>
In-Reply-To: <127714@nixpkgs.nixlore.dev>
References: <127714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127714#issuecomment-865338259
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127714` at 5eb152a7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gnome-inform7 <https://gist.github.com/7fef3af73117053f9c86b8c98b270a44>
- gnome.gnome-documents <https://gist.github.com/9b557c5a02505549de6757b6ac477f69>

  1 package skipped due to time constraints:

- gnome.gnome-software

  24 packages built successfully:

- almanah
- apostrophe
- cawbird
- denemo
- evince (gnome.evince)
- evolution
- evolution-ews
- gajim
- glom
- gnome-builder
- gnome-latex
- gnome-recipes
- gnome.geary
- gnome.gedit
- gnome.gnome-books
- gspell (gnome.gspell)
- gnome.polari
- gnome.sushi
- gtranslator
- osmo
- setzer
- vala-language-server
- xed-editor
- xfce.mousepad

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 127714` at 5eb152a7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnome.gnome-documents <https://gist.github.com/80926dca97da637ac0b89659c24148f8>

  1 package skipped due to time constraints:

- glom

  29 packages built successfully:

- almanah
- apostrophe
- bottles
- cawbird
- cherrytree
- denemo
- evince (gnome.evince)
- evolution
- evolution-ews
- evolutionWithPlugins
- fractal
- gajim
- gnome-builder
- gnome-inform7
- gnome-latex
- gnome-recipes
- gnome.geary
- gnome.gedit
- gnome.gnome-books
- gnome.gnome-software
- gspell (gnome.gspell)
- gnome.polari
- gnome.sushi
- gtranslator
- osmo
- setzer
- vala-language-server
- xed-editor
- xfce.mousepad

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
