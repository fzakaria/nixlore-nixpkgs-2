From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [20.09] pythonPackages.namedlist: 1.7 -> 1.8
Date: Tue, 29 Sep 2020 18:09:13 +0000
Message-ID: <99109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99109
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

backport of #98967:
- ZHF: #97479
  - bump to latest upstream version ([1.8](https://pypi.org/project/namedlist/1.8/), [change log](https://gitlab.com/ericvsmith/namedlist/-/blob/1.8/CHANGES.txt#L4)), thereby gaining support for Python 3.8
- adapt homepage, as upstream [has moved to gitlab.com](https://gitlab.com/ericvsmith/namedlist/-/commit/015f7f523dd3b8af8c7866b8ebf26835b6eccbb8#fda3484edf8db0684440157ce0b110d784d42704_335_341)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/99109
base-commit: cb0c38404c4644422064d022b308dcd84c868334
