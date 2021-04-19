From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jellyfin-media-player: 1.3.1 -> 1.4.0
Date: Mon, 19 Apr 2021 06:55:56 +0000
Message-ID: <119846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119846
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update to latest release (https://github.com/jellyfin/jellyfin-media-player/releases/tag/v1.4.0).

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
```bash
# NixOS
/nix/store/sdm4hxdkagz7j034q1lan39ir4ci0y71-jellyfin-media-player-1.3.1	  893643840
/nix/store/37d9zcq3jif9l5i4ghnji42jf9wqsccm-jellyfin-media-player-1.4.0	  893912160

# macOS
/nix/store/8i0n56yym92k8qzcaka3ddfx8jc58mrh-jellyfin-media-player-1.3.1	  651206032
/nix/store/naf7vc2v722f16rzg0by26g65fkqxg6r-jellyfin-media-player-1.4.0	  651469816
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119846
base-commit: cf00ef6548e6562dd22aa0c61b44c366ce3c6637
