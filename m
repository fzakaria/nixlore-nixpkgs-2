From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?NixOS_23.11_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Wed, 04 Oct 2023 18:01:50 +0000
Message-ID: <259040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259040
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, we are [figsoda](https://github.com/figsoda) & [Ryan Lahfa](https://github.com/RaitoBezarius), the [release managers](https://nixos.github.io/release-wiki/Release-Managers.html) for NixOS 23.11 ("_Tapir_").

As we approach the next release of NixOS, it's time to discuss the upcoming feature freeze period. We want to ensure that this release is as stable and reliable as possible, and your contributions are crucial to achieving that goal, here are the two upcoming dates in that context:

- **2023-10-16**: Restrict breaking changes to [Release Critical Packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html)
- **2023-10-30**: Restrict all breaking changes except for desktop environments.

The complete timeline is available here:

- https://github.com/NixOS/nixpkgs/issues/258640

The first restriction will be in place in 12 days, therefore, we encourage all teams to check in now and mention possible roadblocks, so we get a good overview of what's ahead.

# Blockers

Whether you were pinged or not, we encourage everyone to create issues for release blockers and add them to the [23.11 Blockers project](https://github.com/orgs/NixOS/projects/24) (It is not public yet, so you might not be able to see this if you are not in the organization).

# Check-in

Please comment your status quo and possible issues as soon as possible. We'll check teams once they have checked in.

If you think some subsystem, person or team should be added or removed from this list, update `maintainers/team-list.nix` in time before the next feature freeze announcement.

# Desktop environments

- [x] Cinnamon: @bobby285271 @mkg20001
- [x] Deepin: @wineee
- [ ] Enlightenment: @NixOS/enlightenment
- [x] GNOME: @NixOS/gnome @bobby285271 @dasj19 @amaxine
- [ ] LXQt: @NixOS/lxqt
- [x] Lomiri: @OPNA2608
- [ ] Lumina: @NixOS/lumina
- [x] MATE: @bobby285271 @johannesloetzsch @romildo
- [x] Pantheon: @NixOS/pantheon
- [x] Qt / KDE: @NixOS/qt-kde
- [x] Xfce: @bobby285271 @romildo @muscaln

# Platforms

- [x] Darwin: @NixOS/darwin-maintainers

# Languages ecosystem

- [x] BEAM: @NixOS/beam @minijackson
- [ ] C: @matthewbauer @Mic92
- [x] Coq: @CohenCyril @Zimmi48 @siraben @vbgl @Alizter
- [x] Dhall: @Gabriella439 @ehmry
- [ ] Go: @NixOS/golang
- [ ] Haskell: Haskell: @NixOS/haskell
- [x] Lisp: @NixOS/lisp @hraban
- [x] Lua: @NixOS/lua
- [x] Node.js: @lilyinstarlight @marsam @winterqt
- [x] Ocaml: @NixOS/ocaml
- [x] PHP: @NixOS/php
- [x] Perl: @stigtsp
- [x] Python: @FRidh @mweinelt @jonringer @tjni
- [x] R: @bcdarwin @jbedo
- [ ] Ruby: @marsam
- [x] Rust: @NixOS/rust
- [x] Zig: @AndersonTorres @figsoda

# Compilers, build systems

- [ ] Bazel: @mboes @marsam @uri-canva @avdv @olebedev @groodt @aherrmann @ylecornec
- [x] LLVM: @dtzWill @Ericson2314 @lovek323 @primeos @alyssais @RaitoBezarius @rrbutani @sternenseemann

# Modules

- [ ] ACME: @aanderse @andrew-d @arianvp @emilazy @flokli @m1cr0man
- [x] systemd: @NixOS/systemd

# Internals

- [ ] Docs: @asymmetric @ryantm
- [ ] Marketing: @garbas @tomberek
- [x] Module system: @infinisil @roberth
- [ ] Nix/nix-cli ecosystem: @edolstra @grahamc @nbp
- [x] NixOS tests: @tfc

# Everyone Else

@NixOS/nixpkgs-committers @NixOS/release-engineers

# Finally

No issue is too big or too small, but let's remember that we are all working on the project voluntarily in our free time here, so let's focus on issues that can be realistically addressed in the remaining time before the release.

We thank everyone for their contribution!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259040
