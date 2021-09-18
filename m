From: "j-steinbach" <j-steinbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Moved pyradio from radio/ into audio/ folder
Date: Sat, 18 Sep 2021 12:11:00 +0000
Message-ID: <138414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138414
X-GitHub-Login: j-steinbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

https://github.com/NixOS/nixpkgs/issues/137905

In the end I only moved the *pyradio* package, as it is the only "end-user-application" package and clearly misplaced.
As ordering and categorizing packages is opinionated, I didn't want to do too much. The *audio* folder also is very broad, but again, see the previous sentence.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

----

## Important

This is the first time I am doing a pull request *"ever"*. I am doing this based on [this guide](https://www.dasblinkenlichten.com/how-to-create-a-github-pull-request-pr/) which @Artturin recommended to me. I am getting a bit overwhelmed with the checklist, so I am just going to blindly create the pull request and hope for the best. Sorry about that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138414
base-commit: 4f2ca487b24974d972eddac634514dc0c46f5a85
