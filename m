From: "agbrooks" <agbrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tcltls: 1.6.7 -> 1.7.21
Date: Fri, 21 May 2021 23:03:11 +0000
Message-ID: <123942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123942
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This PR addresses #38406 by upgrading `tcltls` to a version that builds against the default `openssl`.

I'm requesting to merge to `staging` because this PR won't fix #38406 without the changes included in #122472 (the changes in #122472 haven't yet made it to `master` at the time of writing). Please let me know if there's a better way to handle this.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123942
base-commit: 391e94d6bad205a649f634cdd98e4da06403eb0f
