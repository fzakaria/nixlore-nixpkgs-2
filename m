From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kea: 1.5.0-P1 -> 1.8.2
Date: Sun, 27 Dec 2020 21:41:34 +0000
Message-ID: <107759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107759
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A whole bunch of releases. <s>Haven't skimmed the release notes yet, only made sure stuff builds.</s>

https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.8.2
https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.8.1
https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.8.0

https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.7.10
https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.7.9
https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.7.8
https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.7.7
https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.7.6
https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.7.5
https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.7.4
https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.7.3
https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.7.2
https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.7.1
https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.7.0

https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.6.3
https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.6.2
https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.6.1
https://gitlab.isc.org/isc-projects/kea/-/wikis/release%20notes/release-notes-1.6-final

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  ```
  /nix/store/4bk4p1pl6gxsqzrncf7b7yd0rxq99nh2-kea-1.5.0-P1	 341.1M
  /nix/store/whjp7zcavl3ydkkmdn06xil7224fpq1c-kea-1.8.2		 395.6M
  ```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107759
base-commit: 7092dd52f81e72a19249f29bd02306fbcd1ad46a
