From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?=F0=9F=A6=9D_NixOS_22.11_-_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 03 Oct 2022 10:52:27 +0000
Message-ID: <194208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194208
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey everyone, we are [Janne Heß](https://github.com/dasJ) & [Martin Weinelt](https://github.com/mweinelt), the release managers for NixOS 22.11 🦝 ("*Raccoon*").

Today it's time to talk about the feature freeze for the upcoming release. We have two upcoming dates that we'd like to mention in that context:

- **2022-10-17** Updates to release critical packages are restricted
- **2022-10-31** Breaking changes in general are restricted, with the exception of desktop environments

The complete timeline can be found in the

- https://github.com/NixOS/nixpkgs/issues/193585.

So with two weeks to the first restrictions kicking in, we want to encourage all teams to check in now and mention possible roadblocks, so we get a good overview of what's ahead.

## Blockers

Whether you were pinged or not, we encourage everyone to create issues for release blockers and add them to the [22.11 Blockers](https://github.com/orgs/NixOS/projects/13) project.

## Check-In

Please comment your status quo and possible issues as soon as possible. We'll check teams once they have checked in.

If you think some subsystem, person or team should be added to or removed from this list, update `maintainers/team-list.nix` in time before the next feature freeze announcement.

### Desktop environments
- [x] Cinnamon: @bobby285271 @mkg20001
- [x] Enlightenment: @NixOS/enlightenment
- [x] GNOME: @NixOS/gnome @bobby285271 @dasj19 @maxeaubrey
- [x] MATE: @romildo @johannesloetzsch
- [x] Lumina: @NixOS/lumina
- [x] LXQt: @NixOS/lxqt
- [x] Pantheon: @NixOS/pantheon
- [ ] Qt / KDE: @NixOS/qt-kde
- [x] XFCE: @romildo

### Platforms
- [ ] Darwin: @NixOS/darwin-maintainers
- [x] Mobile: @NixOS/mobile-nixos 

### Languages
- [x] BEAM: @NixOS/beam @minijackson
- [x] C: @matthewbauer @Mic92
- [x] Coq: @CohenCyril @Zimmi48 @siraben @vbgl
- [x] Dhall: @Gabriella439 @ehmry
- [x] Go: @c00w @kalbasit @Mic92 @zowoq
- [x] Haskell: @NixOS/haskell
- [x] lua: @NixOS/lua 
- [ ] Perl: @stigtsp 
- [x] PHP: @NixOS/php
- [x] Python: @FRidh @mweinelt @jonringer
- [x] R: @bcdarwin @jbedo
- [x] Ruby: @marsam
- [x] Rust: @LnL7 @Mic92 @zowoq

### Modules
- [x] ACME: @m1cr0man @aanderse @andrew-d @arianvp @emilazy @flokli
- [x] systemd: @NixOS/systemd

### Internals

- [x] Docs: @ryantm @pennae 
- [ ] Marketing: @garbas @tomberek
- [ ] Nix/nix-cli ecosystem: @Profpatsch @edolstra @grahamc @nbp
- [x] NixOS modules & internals: @Ericson2314 @infinisil @alyssais @roberth
- [x] NixOS tests: @tfc

## Finally

No issue is too big or too small, but let's remember that we are all working on the project voluntarily in our free time here, so let's focus on issues that can be realistically addressed in the remaining time before the release.

We thank everyone for their contribution!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194208
