From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bottom: 0.5.6 -> 0.5.7
Date: Sun, 31 Jan 2021 04:08:13 +0000
Message-ID: <111386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111386
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update [bottom](https://github.com/ClementTsang/bottom) from 0.5.6 to 0.5.7

See https://github.com/ClementTsang/bottom/releases/tag/0.5.7
>- Fixes incorrect colours being used the CPU widget in basic mode
>- Fixes hide_table_gap not working in the battery widget
> - Fixes the sorting arrow disappearing in proc widget under some cases
> - Fixes basic mode failing to report CPUs if there are less than 4 entries to report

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
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/marvin opt-in
/status needs_reviewer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111386
base-commit: b76d44b9612b0f2117cbce00a9e9508f068c752e
