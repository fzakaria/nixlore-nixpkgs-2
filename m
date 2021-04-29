From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] php: 7.3.23, 8.0.5, 7.4.18
Date: Thu, 29 Apr 2021 17:48:05 +0000
Message-ID: <121180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121180
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is the first batch of releases after they stopped using their own git and are officially on github, I think. Maybe we should go with #89329 now? ~The 7.4 release also doesn't have any release notes up yet and hasn't seem to hit https://www.php.net/distributions/ yet~.

https://www.php.net/ChangeLog-7.php#7.3.28
https://www.php.net/ChangeLog-7.php#7.4.18
https://www.php.net/ChangeLog-8.php#8.0.5

cc @NixOS/php

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s): `php`, `nextcloud`, `wordpress`, `mediawiki`
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121180
base-commit: dbcbb7ec48efe48f593676fde8437d8f1fcfa0f3
