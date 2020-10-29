From: "RedL0tus" <RedL0tus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitlab: Update update.py for the upstream change in repo name
Date: Thu, 29 Oct 2020 04:50:07 +0000
Message-ID: <101992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101992
X-GitHub-Login: RedL0tus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

GitLab has split the CE distribution to another repository named
`gitlab-foss`, making the script unable to find CE releases.

This change also added a `-ee` option to toggle between using
GitLab EE or GitLab CE.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

This PR does not contain any direct change to the `GitLab` package, and I've done the test for fetching updates, it should work just fine.

I'll open another PR to update `GitLab` to the newest version once I've done the testing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101992
base-commit: 8305cce21076ad95c9cd8af42f94a2f774279103
