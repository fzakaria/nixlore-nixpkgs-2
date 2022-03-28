From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a list of subsystem maintainers for release
Date: Mon, 28 Mar 2022 16:10:42 +0000
Message-ID: <165978.c1080842332@nixpkgs.nixlore.dev>
In-Reply-To: <165978@nixpkgs.nixlore.dev>
References: <165978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165978#issuecomment-1080842332
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I hope this is what you were after.
Generated list looks like this (let's hope the code block prevents pings):
```
$ scripts/feature-freeze-teams.pl
GitHub username: dasJ
GitHub personal access token (no echo):

PostgreSQL: @thoughtpolice
Cleanup: @ajs124
C: @matthewbauer @mic92
Docs: @NixOS/nixos-release-managers
PHP: @NixOS/php @ma27
Erlang: @NixOS/beam
Python: @fridh @mweinelt @jonringer
Podman: @NixOS/podman
Coq: @CohenCyril @Zimmi48 @siraben @vbgl
Darwin: @NixOS/darwin-maintainers
Go: @c00w @cstrahan @Frostman @kalbasit @mic92 @orivej @rvolosatovs @zowoq
DockerTools: @roberth @utdemir
NixOS Modules / internals: @ericson2314 @infinisil @alyssais @roberth
Rust: @andir @lnl7 @mic92 @zowoq
Marketing: @garbas @tomberek
Blockchains: @mmahut @RaghavSood
Emacs: @adisbladis
Haskell: @NixOS/haskell
Everyone else: @NixOS/nixpkgs-committers @NixOS/release-engineers
NixOS tests: @tfc
Docs: @ryantm
gnome: @NixOS/gnome @dasj19 @maxeaubrey
Perl: @stigtsp
systemd: @NixOS/systemd
Mobile: @samueldr
Pantheon: @NixOS/pantheon
Vim/Neovim: @jonringer @softinio @teto
Ruby: @marsam
Dhall: @Gabriel439 @ehmry
Cinnamon: @mkg20001
R: @bcdarwin @jbedo
Nix/nix-cli ecosystem: @Profpatsch @edolstra @grahamc @nbp
Qt / KDE: @NixOS/qt-kde
Bazel: @mboes @marsam @uri-canva @avdv @olebedev @groodt @aherrmann @ylecornec
```
