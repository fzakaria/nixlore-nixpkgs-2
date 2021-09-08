From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/cloudflared-dns: init
Date: Wed, 08 Sep 2021 18:31:08 +0000
Message-ID: <137123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137123
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I was bored and this was something nice to work on.

~~NOTE: I didn't add a `meta.maintainers` as my entry in maintainer-list is currently in flux in another [unmerged PR](https://github.com/NixOS/nixpkgs/pull/131526).~~ Now merged.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Security
`systemd-analyze security` score: `→ Overall exposure level for cloudflared-dns.service: 2.2 OK 🙂` ([full output](https://i.ckie.dev/42G6XUJ.txt))

###### Example Usage

[`ckiee/nixfiles`:`modules/services/coredns/default.nix`](https://github.com/ckiee/nixfiles/blob/d3427381a45da47561b099197e07bba257cfbf8c/modules/services/coredns/default.nix#L27-L30)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/137123
base-commit: f584ae375075fef3b635a3d4c16003c322173e3d
