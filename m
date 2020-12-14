From: "samb96" <samb96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tor-browser-bundle-bin: 10.0.5 -> 10.0.7
Date: Mon, 14 Dec 2020 23:29:58 +0000
Message-ID: <106930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106930
X-GitHub-Login: samb96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to the latest version of tor-browser-bundle-bin. The URL for the old version 10.0.5 is returning 404.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

maintainers: @joachifm @hax404 @KarlJoad @matejc @offlinehacker @scaredmushroom @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106930
base-commit: eb3016b5add71eed3ff0e544d5272d11cf803815
