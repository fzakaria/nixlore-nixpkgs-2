From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?:otter:_NixOS_23.05_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 03 Apr 2023 10:22:47 +0000
Message-ID: <224457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224457
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone, we are [Ryan Lahfa](https://github.com/RaitoBezarius) & [Martin Weinelt](https://github.com/hexa), the release managers for NixOS 23.05 :otter: ("_Stoat_").

As we approach the next release of NixOS, it's time to discuss the upcoming feature freeze period. We want to ensure that this release is as stable and reliable as possible, and your contributions are crucial to achieving that goal, here are the two upcoming dates in that context:

- **17th April 2023 (17/04/2023)**: Restrict breaking changes to [Release Critical Packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html)
- **1st May 2023 (01/05/2023)**: Restrict all breaking changes except for desktop environments.

The complete timeline is available here: 

- https://github.com/NixOS/nixpkgs/issues/223562

The first restriction will be in place in two weeks, therefore, we encourage all teams to check in now and mention possible roadblocks, so we get a good overview of what's ahead.

# Blockers

Whether you were pinged or not, we encourage everyone to create issues for release blockers and add them to the [23.05 Blockers project](https://github.com/orgs/NixOS/projects/14).

# Check-in

Please comment your status quo and possible issues as soon as possible. We'll check teams once they have checked in.

If you think some subsystem, person or team should be added or removed from this list, update `maintainers/team-list.nix` in time before the next feature freeze announcement.

# Desktop environments

- [x] Deepin: @wineee
- [x] Cinnamon: @bobby285271 @mkg20001
- [ ] LXQt: @NixOS/lxqt 
- [ ] Xfce: @romildo @muscaln
- [ ] MATE: @johannesloetzsch @romildo
- [ ] Enlightenment: @NixOS/enlightenment 
- [x] GNOME: @NixOS/gnome 
- [x] Qt / KDE: @NixOS/qt-kde 
- [ ] Lumina: @NixOS/lumina
- [x] Pantheon: @NixOS/pantheon 

# Platforms

- [ ] Darwin: @NixOS/darwin-maintainers 
- [x] Mobile: @NixOS/mobile-nixos 

# Languages ecosystem

- [x] BEAM: @NixOS/beam 
- [ ] C: @matthewbauer @Mic92
- [x] Coq: @CohenCyril @Zimmi48 @siraben @vbgl @Alizter
- [x] Dhall: @Gabriella439 @ehmry
- [x] Go: @c00w @kalbasit @Mic92 @zowoq @qbit
- [x] Haskell: Haskell: @NixOS/haskell 
- [x] Lua: @NixOS/lua
- [ ] Perl: @stigtsp
- [x] PHP: @NixOS/php
- [x] Python: @FRidh @mweinelt @jonringer
- [x] R: @bcdarwin @jbedo
- [ ] Ruby: @marsam
- [x] Rust: @figsoda @LnL7 @Mic92 @tjni @winterqt @zowoq
- [x] Node.js: @lilyinstarlight @marsam @winterqt @yu-re-ka
- [ ] Crystal: @NixOS/crystal-lang 
- [x] OCaml: @NixOS/ocaml 

# Compilers, build systems

- [ ] Bazel: @mboes @marsam @uri-canva @avdv @olebedev @groodt @aherrmann @ylecornec
- [x] LLVM: @dtzWill @Ericson2314 @lovek323 @primeos @alyssais @RaitoBezarius @rrbutani @sternenseemann
- [x] CUDA: @NixOS/cuda-maintainers 
- [x] ROCm: @NixOS/rocm-maintainers 
- [ ] Exotic platforms: @NixOS/exotic-platform-maintainers 
- [ ] Static builds: @NixOS/static 

# Programs

- [ ] Freedesktop: @NixOS/freedesktop 
- [x] Geospatial: @NixOS/geospatial 
- [ ] Kodi: @NixOS/kodi 
- [x] Podman: @NixOS/podman 
- [x] Kubernetes: @NixOS/kubernetes 
- [x] NeoVim: @NixOS/neovim 
- [x] emacs: @NixOS/emacs 

# Modules

- [x] ACME: @aanderse @andrew-d @arianvp @emilazy @flokli @m1cr0man
- [x] systemd: @NixOS/systemd 

# Installer

- [ ] Calamares NixOS extensions: @NixOS/calamares-nixos-extensions 

# Internals

- [x] Docs: @asymmetric @ryantm
- [x] NixOS Modules / internals: @Ericson2314 @infinisil @alyssais @roberth
- [ ] Nix/nix-cli ecosystem: @Profpatsch @edolstra @grahamc @nbp
- [x] NixOS tests: @tfc
- [x] Marketing: @garbas @tomberek

# Finally

No issue is too big or too small, but let's remember that we are all working on the project voluntarily in our free time here, so let's focus on issues that can be realistically addressed in the remaining time before the release.

We thank everyone for their contribution!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224457
