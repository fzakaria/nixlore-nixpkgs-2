From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libsForQt5.qtfeedback: init at unstable-2018-09-03
Date: Thu, 06 May 2021 16:48:13 +0000
Message-ID: <121934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121934
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
useful for https://github.com/NixOS/nixpkgs/pull/121345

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

I got the `preConfigure` line from https://github.com/OpenMandrivaAssociation/qt5-qtfeedback/blob/master/qt5-qtfeedback.spec and the `postFixup` one from https://git.alpinelinux.org/aports/tree/community/qt5-qtfeedback/APKBUILD.
The licenses are really confusing, but what I put is conforming to the header of e.g. https://github.com/qt/qtfeedback/blob/a14bd0bb1373cde86e09e3619fb9dc70f34c71f2/src/feedback/qfeedbackglobal.h.
I have no idea how to make the tests actually do something.
cc @NixOS/qt-kde

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121934
base-commit: 1f5baa4bf866b7443a1d0e3df7ed0dcf52ad64ca
