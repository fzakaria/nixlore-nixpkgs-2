From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_flatpak:_1.10.2_=E2=86=92_1.12.2?=
Date: Sat, 16 Oct 2021 20:45:33 +0000
Message-ID: <141913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141913
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Version bump from 1.10.x stable series to the new 1.12.x stable series.

Changes:
- https://github.com/flatpak/flatpak/releases/tag/1.11.1
- https://github.com/flatpak/flatpak/releases/tag/1.11.2
- https://github.com/flatpak/flatpak/releases/tag/1.11.3
- https://github.com/flatpak/flatpak/releases/tag/1.12.0
- https://github.com/flatpak/flatpak/releases/tag/1.12.1
- https://github.com/flatpak/flatpak/releases/tag/1.12.2

Security advisories:
- https://github.com/flatpak/flatpak/security/advisories/GHSA-67h7-w3jq-vh4q

Note that 1.11.x releases were release-candidates for 1.12.

###### Things done

1. Bumped version/hash
2. Removed patches that aren't relevant anymore.
3. Updated paths

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## Passing tests

- [x] flatpak/test-auth.sh.test
- [x] flatpak/test-basic.sh.test
- [x] flatpak/test-build-update-repo.sh.test
- [ ] flatpak/test-bundle@system-norevokefs.wrap.test
- [ ] flatpak/test-bundle@system.wrap.test
- [ ] flatpak/test-bundle@user.wrap.test
- [x] flatpak/test-completion.sh.test
- [x] flatpak/test-config.sh.test
- [x] flatpak/test-context.test
- [x] flatpak/test-default-remotes.sh.test
- [x] flatpak/test-exports.test
- [x] flatpak/test-extensions.sh.test
- [x] flatpak/test-http-utils.sh.test
- [x] flatpak/test-info@system.wrap.test
- [x] flatpak/test-info@user.wrap.test
- [x] flatpak/test-instance.test
- [x] flatpak/test-oci-registry@system.wrap.test
- [x] flatpak/test-oci-registry@user.wrap.test
- [x] flatpak/test-oci.sh.test
- [x] flatpak/test-override.sh.test
- [x] flatpak/test-portal.test
- [ ] flatpak/test-prune.sh.test
- [x] flatpak/test-repo@system,oldsummary.wrap.test
- [x] flatpak/test-repo@system-norevokefs.wrap.test
- [x] flatpak/test-repo@system.wrap.test
- [x] flatpak/test-repo@user,oldsummary.wrap.test
- [x] flatpak/test-repo@user.wrap.test
- [ ] flatpak/test-run@system,deltas.wrap.test
- [ ] flatpak/test-run@system,nodeltas.wrap.test
- [ ] flatpak/test-run@system-norevokefs,deltas.wrap.test
- [ ] flatpak/test-run@system-norevokefs,nodeltas.wrap.test
- [ ] flatpak/test-run@user,deltas.wrap.test
- [ ] flatpak/test-run@user,nodeltas.wrap.test
- [x] flatpak/test-sideload@system.wrap.test
- [x] flatpak/test-sideload@user.wrap.test
- [x] flatpak/test-subset@system.wrap.test
- [x] flatpak/test-subset@user.wrap.test
- [x] flatpak/test-summaries@system.wrap.test
- [x] flatpak/test-summaries@user.wrap.test
- [x] flatpak/test-unused.sh.test
- [x] flatpak/test-update-portal@system.wrap.test
- [x] flatpak/test-update-portal@user.wrap.test
- [x] flatpak/test-update-remote-configuration@newsummary.wrap.test
- [x] flatpak/test-update-remote-configuration@oldsummary.wrap.test
- [x] flatpak/testcommon.test
- [x] flatpak/testlibrary.test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141913
base-commit: 675c3b3d02b1c6f9750e8221fe5322245321b29c
