From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tdm: 2.07 -> 2.08
Date: Sun, 06 Sep 2020 18:50:20 +0000
Message-ID: <97307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97307
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Tagging @dhtnseri @Lassulus .

Among other things, this version fixes a series of GSGL issues that cause a "black screen" (present in version 2.07) on Intel cards.
However, on my system this version fails to detect the soundcard via OpenAL. With 2.07 I have sound.
Might need to wait for 2.09 to have both video and sound working :sweat_smile:

Can one of you confirm if sound works on your system with 2.08?
If yes this could be dependent on the version of OpenAL.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97307
base-commit: e6cbcc2ac1f042e13d36a5c8f5c89777dad128b5
