From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_00/18]_noto-fonts-emoji:_unstable-2019-10-22_=E2=86=92_u?= =?utf-8?q?nstable-2020-08-20;_twitter-color-emoji:_12.1.5_=E2=86=92_13.0.?= =?utf-8?q?1?=
Date: Tue, 25 Aug 2020 22:17:29 +0000
Message-ID: <96315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96315
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update Noto Color Emoji and Twitter Color Emoji to support Unicode 13.0 for new emojis like 🏳️‍⚧️.

Following renderings are with the updated fonts from this PR:

* [Twitter Color Emoji](https://sterni.lv/tmp/twemoji.png) (the hole stems from the fact as far as I can see that twemoji is missing man with veil, person with veil and their variations)
* [Noto Color Emoji](https://sterni.lv/tmp/noto.png)

###### TODO

- [x] update `noto-fonts-emoji`
- [x] update / fix `twitter-emoji-color`
- [ ] test packages depending on these changes (aka `nixpkgs-review`)?

Also feedback especially on the new python packages would be appreciated. I'm not sure if there's a better way to handle the `extras` than I'm doing right now.

Also sorry for the huge PR, but all these changes are more or less related to each other, so opening thousands of PRs would be more of a hassle, I guess.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/96315
base-commit: 1e82e12a40ed65316e9e221aec74b3d1b51a80ba
