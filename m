From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Pantheon updates 2021-09-28
Date: Wed, 29 Sep 2021 01:02:22 +0000
Message-ID: <139821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139821
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Part of Pantheon 6.0.2 updates (previous one at #139163).

| Package | Change log | Diff |
|:---:|:---:|:---:|
| pantheon.elementary-code | [6.0.1](https://github.com/elementary/code/releases/tag/6.0.1) | [6.0.0...6.0.1](https://github.com/elementary/code/compare/6.0.0...6.0.1) |
| pantheon.switchboard-plug-onlineaccounts | [6.2.1](https://github.com/elementary/switchboard-plug-onlineaccounts/releases/tag/6.2.1) | [6.2.0...6.2.1](https://github.com/elementary/switchboard-plug-onlineaccounts/compare/6.2.0...6.2.1) |
| pantheon.elementary-files | [6.0.3](https://github.com/elementary/files/releases/tag/6.0.3) | [6.0.2...6.0.3](https://github.com/elementary/files/compare/6.0.2...6.0.3) |
| pantheon.elementary-mail | [6.2.0](https://github.com/elementary/mail/releases/tag/6.2.0) | [6.1.1...6.2.0](https://github.com/elementary/mail/compare/6.1.1...6.2.0) |
| pantheon.wingpanel-indicator-notifications | [6.0.1](https://github.com/elementary/wingpanel-indicator-notifications/releases/tag/6.0.1) | [6.0.0...6.0.1](https://github.com/elementary/wingpanel-indicator-notifications/compare/6.0.0...6.0.1) |
| pantheon.elementary-tasks | [6.0.4](https://github.com/elementary/tasks/releases/tag/6.0.4) | [6.0.3...6.0.4](https://github.com/elementary/tasks/compare/6.0.3...6.0.4) |
| pantheon.wingpanel | [3.0.1](https://github.com/elementary/wingpanel/releases/tag/3.0.1) | [3.0.0...3.0.1](https://github.com/elementary/wingpanel/compare/3.0.0...3.0.1) |
| pantheon.switchboard-plug-applications | [6.0.1](https://github.com/elementary/switchboard-plug-applications/releases/tag/6.0.1) | [6.0.0...6.0.1](https://github.com/elementary/switchboard-plug-applications/compare/6.0.0...6.0.1) |
| pantheon.wingpanel-applications-menu | [2.9.0](https://github.com/elementary/applications-menu/releases/tag/2.9.0) | [2.8.2...2.9.0](https://github.com/elementary/applications-menu/compare/2.8.2...2.9.0) |

Dependency update:

- https://github.com/elementary/applications-menu/pull/506

###### Things done

- [x] Rebuilt NixOS from this PR to test the change.
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139821
base-commit: 8a587c79f6c970059b98a9e30e10bb33674b6340
