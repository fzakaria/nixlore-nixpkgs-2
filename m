From: "higebu" <higebu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gobgpd: init at 2.26.0
Date: Sat, 30 Jan 2021 15:17:05 +0000
Message-ID: <111316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111316
X-GitHub-Login: higebu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

GoBGP is an open source BGP implementation. https://github.com/osrg/gobgp
Related to: https://github.com/NixOS/nixpkgs/pull/111083

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
    ```console
    $ nix path-info -S /nix/store/by6m9mkjfphj7q6cq5vx58jwj904dp8a-gobgpd-2.26.0
    /nix/store/by6m9mkjfphj7q6cq5vx58jwj904dp8a-gobgpd-2.26.0          15990496
    ```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/111316)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111316
base-commit: 7ab382b585788fc588dcabbde590f4b4fe04f154
