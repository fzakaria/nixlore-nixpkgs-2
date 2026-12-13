From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lsiutil, raspberrypi-eeprom, teeworlds: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 14:35:30 +0000
Message-ID: <601765.c7674197237@nixpkgs.nixlore.dev>
In-Reply-To: <601765@nixpkgs.nixlore.dev>
References: <601765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601765#issuecomment-7674197237
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601765`
Commit: [`a9d3fbedcefcf381b18d1827905ef9d15afbf294`](https://github.com/NixOS/nixpkgs/commit/a9d3fbedcefcf381b18d1827905ef9d15afbf294) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9d3fbedcefcf381b18d1827905ef9d15afbf294..pull/601765/head))
Merge: [`0c9a50525004162c633f365fb60d48ffc38a2c2e`](https://github.com/NixOS/nixpkgs/commit/0c9a50525004162c633f365fb60d48ffc38a2c2e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49121798837/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/svhnq9r5hwxn3ys4cwxq7q5n1lgfbmdm-lsiutil-1.72 \
  /nix/store/xax0cnk3ri6gc5j9rwzgj6r0nkcjza3n-teeworlds-0.7.5 \
  /nix/store/h4ag5lnnhcj97m378xi3jr7afyfv18lk-raspberrypi-eeprom-2026.10.30-2712 \
  /nix/store/1z9dzh71xpd98fp1li1wh3ghmkh2ixz9-teeworlds-0.7.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j7qpqq8n2v39hvakbyp9vwb7krjvjy08-teeworlds-0.7.5 \
  /nix/store/vyssr72bdqd3i5693923w7jhr0daa5bx-lsiutil-1.72 \
  /nix/store/8iiwz52a6ia3kss1q5lm4ggbcd6n8f2p-teeworlds-0.7.5 \
  /nix/store/7jq6yrqxki9chkpjg18a06zd4ai7m7dn-raspberrypi-eeprom-2026.10.30-2712
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x50fh38z70hnylhgb1q6230ni9v91q6f-teeworlds-0.7.5 \
  /nix/store/25a4ciys49s0dixp0ycdmij4dhw2cbas-teeworlds-0.7.5
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- lsiutil
- teeworlds-server
- raspberrypi-eeprom
- teeworlds

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- lsiutil
- teeworlds-server
- raspberrypi-eeprom
- teeworlds

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- teeworlds
- teeworlds-server
