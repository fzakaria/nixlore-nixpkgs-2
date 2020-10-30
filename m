From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chrony: 3.5.1 -> 4.0
Date: Fri, 30 Oct 2020 20:45:21 +0000
Message-ID: <102185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102185
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

> Add support for Network Time Security (NTS) authentication

https://chrony.tuxfamily.org/news.html

###### Things done

I have no idea if the patches are still needed.

I didn't test the module yet. I'll do soon.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/nix/store/rdslg5cpzffdv8jrg79ylk8pzzfj3k08-chrony-3.5.1          47.8M
/nix/store/17jzdhmz5rxxw7rbf820l13cqrr901lk-chrony-4.0    44.1M

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102185
base-commit: 5a22c6f167f5e7800710772e3ddb6d98cf7c191d
