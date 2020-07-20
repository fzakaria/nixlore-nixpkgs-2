From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_python3.pkgs.pygobject3:_3.36.0_=E2=86=92_3.36.1?=
Date: Mon, 20 Jul 2020 00:14:13 +0000
Message-ID: <93492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93492
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

This won’t get picked up by r-ryantm.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/pygobject/3.36/pygobject-3.36.1.news) look okay:

> 3.36.1 - 2020-05-06
> -------------------
>
> * tests: Fix failing tests with pytest 5.4.0+
> * Gtk: Add override to make sure both TreeModelSort.new_with_model and
>   TreeModel.sort_new_with_model exist independend of the gtk version
> * Gtk.Template: Fix initialisation order errors with Widgets getting created from C
>   (potentially through other templates) [:issue:`257`](https://gitlab.gnome.org/GNOME/pygobject/issues/257) [:issue:`386`](https://gitlab.gnome.org/GNOME/pygobject/issues/386) [:issue:`341`](https://gitlab.gnome.org/GNOME/pygobject/issues/341) [:mr:`140`](https://gitlab.gnome.org/GNOME/pygobject/merge_requests/140) (:user:`Jean Felder <jfelder>`)
> * Gtk.Template: Fix errors when calling init_template() multiple times [:mr:`140`](https://gitlab.gnome.org/GNOME/pygobject/merge_requests/140) (:user:`Jean Felder <jfelder>`)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93492
base-commit: 83442a3533b37e65f1344b2139aeb33013328de2
