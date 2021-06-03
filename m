From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libimobiledevice: 1.3.0 -> unstable-2021-06-02
Date: Thu, 03 Jun 2021 06:40:06 +0000
Message-ID: <125470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125470
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
one of libimobiledevice's tools `ideviceenterrecovery` doesn't work right with iOS 14
```
~ ^ ideviceenterrecovery 00008020-001A58582283002E
Telling device with udid 00008020-001A58582283002E to enter recovery mode.
Failed to enter recovery mode.
Device is successfully switching to recovery mode.
```
tested with an iPhone Xs running iOS 14.5.1
```
nixpkgs on  libimobiledevice ^ /nix/store/xhpzbwh6q4bvjdg23vywzrvbpn6r8hsz-libimobiledevice-unstable-2021-06-02/bin/ideviceenterrecovery 00008020-001A58582283002E
Telling device with udid 00008020-001A58582283002E to enter recovery mode.
Device is successfully switching to recovery mode
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125470
base-commit: 141b2b111d7aa5f8132edd0fc4f78fb2c2402ebb
