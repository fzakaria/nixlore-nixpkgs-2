From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] faad2: 2.8.8 -> 2.9.2
Date: Wed, 17 Jun 2020 11:37:59 +0000
Message-ID: <90669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90669
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/knik0/faad2/blob/2_9_2/ChangeLog

Switch upstream to GitHub. It's unclear to me whether the repo is "official":
- [webpage](https://www.audiocoding.com/downloads.html) still offers 2.8.8 tarball for download
- the main repo seems to be located on [sourceforge](https://sourceforge.net/projects/faac/) but appears inactive
- sourceforge page links to the github repo
- [Debian](https://packages.debian.org/source/bullseye/faad2) ships the 2.9.2 version from github repo

###### Motivation for this change

Fixes: https://nvd.nist.gov/vuln/detail/CVE-2019-6956 (at least)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @codyopel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90669
base-commit: 75a9b7f905012f6eb4c7759391b9ba6030085d02
