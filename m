From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] efibooteditor, nest-cli, opengist, pfetch: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 14:45:33 +0000
Message-ID: <601776.c7674350591@nixpkgs.nixlore.dev>
In-Reply-To: <601776@nixpkgs.nixlore.dev>
References: <601776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601776#issuecomment-7674350591
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601776`
Commit: [`81f81719434e7e14d18ac396aac9a92ec50d9aae`](https://github.com/NixOS/nixpkgs/commit/81f81719434e7e14d18ac396aac9a92ec50d9aae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81f81719434e7e14d18ac396aac9a92ec50d9aae..pull/601776/head))
Merge: [`9056d2e40dae74999c0d9dd7c6f06a80fb68ec3c`](https://github.com/NixOS/nixpkgs/commit/9056d2e40dae74999c0d9dd7c6f06a80fb68ec3c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49122609394/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nh2000h1vy9ff8xm2krjj5niaph2av8a-pfetch-1.11.0 \
  /nix/store/pir8bzm1zrsrd2amqjhczxaw8lph7jlb-opengist-1.16.0 \
  /nix/store/sdm654kksp9ilasvzmlkj24vi3g0nr7s-efibooteditor-1.5.5 \
  /nix/store/7c88cy6b6w2nmlwv9pwg5jjq7zc79j41-nest-cli-12.0.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s7jm9piblx0r1sdss7j7wc96h0f0c39s-opengist-1.16.0 \
  /nix/store/i56s5qr76rkph8gn4ar4zqrgjmr3das4-nest-cli-12.0.15 \
  /nix/store/52k0ncmzmmqhynazdi471i1xmkdpcmnl-pfetch-1.11.0 \
  /nix/store/v3ds51lsrclyxc1mkw8yiqk9xwvj21j6-efibooteditor-1.5.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h66idi020djv5l60zbazj2v4s8591arr-nest-cli-12.0.15 \
  /nix/store/09sc8zlpkrq02nr678q20rvhx37mjlaw-pfetch-1.11.0 \
  /nix/store/f2l5l99a8427vfbamw9jjr8xy0rj8ic1-opengist-1.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- nest-cli
- pfetch
- opengist
- efibooteditor

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- nest-cli
- pfetch
- opengist
- efibooteditor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- nest-cli
- opengist
- pfetch
