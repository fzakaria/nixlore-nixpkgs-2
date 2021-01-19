From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnomeExtensions.fuzzy-app-search: init at 4
Date: Tue, 19 Jan 2021 21:14:28 +0000
Message-ID: <110017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110017
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add support for [GNOME extension Fuzzy App Search](https://gitlab.com/Czarlie/gnome-fuzzy-app-search)

The patch is necessary because Nix doesn't use `/usr/share/applications` and `~/.local/share/applications`. I've opened a [PR](https://gitlab.com/Czarlie/gnome-fuzzy-app-search/-/merge_requests/1) to apply this patch to the extension.

Example in [README](https://gitlab.com/Czarlie/gnome-fuzzy-app-search/-/blob/master/README.md) works:

![image](https://user-images.githubusercontent.com/6047658/105093686-6d9b5e80-5aa3-11eb-8481-5924726fb828.png)


###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110017
base-commit: 7c0db0775275db23ab5472b641e1057a8ca7eba8
