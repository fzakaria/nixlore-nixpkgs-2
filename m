From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python-language-server: 2020-06-19 -> 2020-10-08
Date: Sun, 02 May 2021 16:33:07 +0000
Message-ID: <121522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121522
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This updates to a version of `python-language-server` that supports Python 3.9 (which is also the current `master` of `github:microsoft/python-language-server` at the time of writing).

@thomasjm Pinging you since you are the maintainer; I ran `create-deps.sh` and then added all package versions that were missing during `nix-build` to `manual_deps.txt` until the build succeeded. Was that right?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

Before:
```
/nix/store/s3vmrmpmliwy0sxfpzr7cp0ygkk6xxzc-python-language-server-2020-06-19	  165113576
```
After:
```
/nix/store/2k67mrg6kc690h1m898ga3dryslrcgl3-python-language-server-2020-10-08	  165204600
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121522
base-commit: 13cadfac151df84dc61b1062b2ec648b0ca29af6
