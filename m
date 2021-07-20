From: "k4leg" <k4leg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ventoy-bin: init at 1.0.51
Date: Tue, 20 Jul 2021 17:37:58 +0000
Message-ID: <130824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130824
X-GitHub-Login: k4leg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] other Linux distributions
- Tested execution of all binary files (usually in `result/bin/`)
   - `ventoy`
      - [x] `-i`
      - [x] `-I`
      - [x] `-u`
      - [x] `-l`
      - [x] `-r`
      - [x] `-s`
      - [x] `-g`
      - [x] `-L`
   - [x] `ventoy-extend-persistent`
   - `ventoy-persistent`
      - [x] `-s`
      - [x] `-t`
      - [x] `-l`
      - [x] `-c`
      - [x] `-o`
   - `ventoy-web`
      - [x] `-H`
      - [x] `-p`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130824
base-commit: b6312861504c24b206b1dfac898f3a22b9943aad
