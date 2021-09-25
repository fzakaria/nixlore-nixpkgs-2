From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.ConvertASN1: 0.27 -> 0.33
Date: Sat, 25 Sep 2021 09:00:03 +0000
Message-ID: <139401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139401
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes CVE-2013-7488.
https://metacpan.org/dist/Convert-ASN1/changes

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- openxpki

  22 packages built:

- john
- lbdb
- perl532Packages.CatalystAuthenticationStoreLDAP
- perl532Packages.ConvertASN1
- perl532Packages.CryptPKCS10
- perl532Packages.CryptPerl
- perl532Packages.CryptX509
- perl532Packages.NetLDAP
- perl532Packages.NetLDAPServer
- perl532Packages.NetLDAPServerTest
- perl534Packages.CatalystAuthenticationStoreLDAP
- perl534Packages.ConvertASN1
- perl534Packages.CryptPKCS10
- perl534Packages.CryptPerl
- perl534Packages.CryptX509
- perl534Packages.NetLDAP
- perl534Packages.NetLDAPServer
- perl534Packages.NetLDAPServerTest
- rt
- shelldap
- smokeping
- sympa

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139401
base-commit: c92f96b079bc9710234cfd7054c605a9d2c2bd2c
