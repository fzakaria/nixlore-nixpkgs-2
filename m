From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/tests/chromium: Print the content of chrome://{sandbox,gpu}
Date: Sat, 10 Jul 2021 08:36:32 +0000
Message-ID: <129826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129826
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```console
$ nix-build nixos/tests/chromium.nix -A stable -A ungoogled -A chrome-stable -A chrome-beta -A chrome-dev
/nix/store/binyv1h0ys3nwwdc1w6cv6w8ihxzqqwq-vm-test-run-chromium-stable
/nix/store/6yvn486fcjpj05qfsil0ra2wljl1bax6-vm-test-run-chromium-ungoogled
/nix/store/8bmf7adkcinqh7f8v4f6wrbdb4xy5ypy-vm-test-run-chromium-chrome-stable
/nix/store/cmqcxsrghfmn356b8s8vmzcr8gkd8ra1-vm-test-run-chromium-chrome-beta
/nix/store/s1f89lx5v0j6qqysaqxl9q9z7k634cyg-vm-test-run-chromium-chrome-dev
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129826
base-commit: faec8bbbf78f3a1e3439c321c2270b2f9209bff1
