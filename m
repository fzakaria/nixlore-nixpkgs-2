From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] vscode-extensions: Update/add extensions
Date: Sat, 06 Feb 2021 22:34:10 +0000
Message-ID: <112230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112230
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the following extensions:

- ms-azuretools.vscode-docker: 0.8.1 -> 1.9.1
- scala-lang.scala: 0.4.5 -> 0.5.1
- scalameta.metals: 1.9.10 -> 1.9.13

Adds the following extensions:

- alygin.vscode-tlaplus: 1.5.3
- baccata.scaladex-search: 0.0.1
- codezombiech.gitignore: 0.6.0
- edonet.vscode-command-runner: 0.0.116
- github.vscode-pull-request-github: 0.22.0
- mishkinf.goto-next-previous-member: 0.0.5
- shyykoserhiy.vscode-spotify: 3.2.1
- slevesque.vscode-multiclip: 0.1.5
- timonwong.shellcheck: 0.12.3
- xyz.local-history: 1.8.1
- yzhang.markdown-all-in-one: 3.4.0
- zhuangtongfa.material-theme: 3.9.12

Remaining changes are a result of automatic reformatting via the nixfmt
extension.

###### Motivation for this change

Wanting newer / more extensions without maintaining a list of all the versions/shas myself ;)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] ~Tested execution of all binary files (usually in `./result/bin/`)~ - doesn't apply
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112230
base-commit: 06733bcf290555154666410f2fb30ee4a2aba6c0
