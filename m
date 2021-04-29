From: "mfossen" <mfossen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kopia: 0.7.3 -> 0.8.4
Date: Thu, 29 Apr 2021 22:52:01 +0000
Message-ID: <121215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121215
X-GitHub-Login: mfossen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change


###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/nix/store/pgafij1isn2w2558d7pfa73n5awr4m82-kopia-0.7.3	 59.8M

/nix/store/9bszqbbbxlkv875f7gblmycy9iig1vyh-kopia-0.8.4	 60.1M

Generated using `nix-update`, and removed `postConfigure` step since the source file couldn't be found in the vendor directory during the build and kept failing.

I attempted to `go mod vendor` for kopia and for the package that lists `speakeasy` as its direct dependency, but couldn't find it.

I was able to successfully connect to a repository created with an older version and take a backup.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121215
base-commit: 0f3c3e87a62432b80ec60f6f9a6a0c32df34462c
