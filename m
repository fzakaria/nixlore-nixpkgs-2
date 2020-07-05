From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] marwaita: init at 2020-07-01
Date: Sun, 05 Jul 2020 14:09:36 +0000
Message-ID: <92336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92336
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Marwaita](https://www.pling.com/p/1239855/) is a GTK theme supporting Budgie, Pantheon, Mate and Xfce4 desktops.

![4dd0f5eb29247bc0d15d56e66cc8dce640b7 (1)](https://user-images.githubusercontent.com/1217934/86534569-b006a080-beaf-11ea-8e02-80d1347a08f8.png)

![08547d71610893d43db3795c477e79d31829 (1)](https://user-images.githubusercontent.com/1217934/86534572-b4cb5480-beaf-11ea-8d21-c4d75dd4f860.png)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92336
base-commit: a8eeae9efe8719e55b70ba2a1e8f9920c8cf742a
