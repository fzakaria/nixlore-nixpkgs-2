From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] frangipanni: init at 0.4.0
Date: Tue, 30 Mar 2021 08:44:51 +0000
Message-ID: <118026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118026
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Add [frangipanni](https://github.com/birchb1024/frangipanni)
```ShellSession
$ find .github | ./result/bin/frangipanni 
github
    labeler.yml
    CODEOWNERS
    workflows
        labels.yml
        editorconfig.yml
        pending
            clear.yml
            set.yml
        rebase.yml
        manual
            nixos.yml
            nixpkgs.yml
        merge-staging.yml
    stale.yml
    PULL_REQUEST_TEMPLATE.md
    STALE-BOT.md
    ISSUE_TEMPLATE
        md
        out_of_date_package_report.md
        bug_report.md
        packaging_request.md
    CONTRIBUTING.md
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118026
base-commit: 209f782600b1b9e79ad9a6a3b9118befd7633c9a
