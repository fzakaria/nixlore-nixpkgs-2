From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dbeaver: 7.3.5 -> 21.0.0
Date: Sun, 28 Feb 2021 19:52:37 +0000
Message-ID: <114693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114693
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
New upstream release https://dbeaver.io/2021/02/28/dbeaver-21-0/.

Upstream switched to calendar versioning therefore the large version bump.

@samueldr you mentioned in https://github.com/NixOS/nixpkgs/pull/108417#issuecomment-762598749 that you tried to build under aarch64 - this should now be possible (see https://github.com/dbeaver/dbeaver/commit/699f1e2b5e388cbd7843ead58c78ebcbd1d6e578). If you got time, can you try if building/running under aarch64 works now?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/yhv8qi7k96d9ly5v17qqnn2i05wynij8-dbeaver-ce-7.3.5	 1354920448
/nix/store/lijnnm6j2h6bi0y4srjmrv8qdn4rb5wh-dbeaver-ce-21.0.0	 1355222928
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114693
base-commit: 9a55d0b373e631dcfd5a6cf4ce8f1c14c9f888ac
