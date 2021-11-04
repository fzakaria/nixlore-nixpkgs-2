From: "flexagoon" <flexagoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mullvad-vpn: fix the .desktop file
Date: Thu, 04 Nov 2021 17:12:33 +0000
Message-ID: <144636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144636
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In commit #143353 I changed the .desktop file to disable update notifications in Mullvad. However, I placed the "env" command inside of quotation marks, which made the .desktop file broken. This PR fixes the issue.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/144636
base-commit: 164173d0fc914ec5f70b67cf1c8b2f03142cb7fc
