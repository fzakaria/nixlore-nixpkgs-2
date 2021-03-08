From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glib: 2.66.4 -> 2.66.8
Date: Mon, 08 Mar 2021 18:24:36 +0000
Message-ID: <115436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115436
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Maintenance version bump. Took rebasing the override patch as some safeties got added. I duplicated the setuid checking, but did not add multi-directory support, as it didn't seem necessary. Happy to fix the patch up if there's some preference.

I haven't "fully" tested this yet (read: actually running my system on it) as it's taking a while to rebuild everything.

https://ftp.fau.de/gnome/sources/glib/2.66/glib-2.66.5.news
https://ftp.fau.de/gnome/sources/glib/2.66/glib-2.66.6.news
https://ftp.fau.de/gnome/sources/glib/2.66/glib-2.66.7.news

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115436
base-commit: de78745bddf32e69db0bdc2fb30fd282eaaeff3c
