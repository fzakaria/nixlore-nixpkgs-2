From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dmenu-wayland, flowtime, linyaps, sticky-notes, wpsoffice: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 14:42:35 +0000
Message-ID: <601767.c7674305768@nixpkgs.nixlore.dev>
In-Reply-To: <601767@nixpkgs.nixlore.dev>
References: <601767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601767#issuecomment-7674305768
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601767`
Commit: [`f4e6373a2c1968897faf537638b59cd54d37b4f8`](https://github.com/NixOS/nixpkgs/commit/f4e6373a2c1968897faf537638b59cd54d37b4f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4e6373a2c1968897faf537638b59cd54d37b4f8..pull/601767/head))
Merge: [`7a6402567bf0098bb46343ea3d01b2658c2c0aa4`](https://github.com/NixOS/nixpkgs/commit/7a6402567bf0098bb46343ea3d01b2658c2c0aa4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49121946400/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lijw9002w1jq1kqnkd12r0m102hxvk57-wofi-pass-24.1.0 \
  /nix/store/wf0ji3vk1vagbw61djg8x1j1cb3r2qjs-dmenu-wayland-0-unstable-2023-05-18 \
  /nix/store/m8g2d5k04yhzll6xv21vivzl83g8mapb-password-store-1.7.4 \
  /nix/store/kpw2kmi8ymcwq6wlw2amr0q6w9bnyy1m-sticky-notes-0.2.7 \
  /nix/store/l7hfqxqlikssq866wv4k02rvawp0zdvf-linyaps-1.14.4 \
  /nix/store/vladzaaggqfwxk4xjpw3bbzqzrrf3zqs-flowtime-6.5 \
  /nix/store/5wda8hf7kp5smq5cnrw6yh7h1vhhrqfb-dmenu-wayland-0-unstable-2023-05-18-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/84sm0amsl0cb9vr886sij3gdnn6w8z1v-sticky-notes-0.2.7 \
  /nix/store/xg92k37p0vv1ianv0iygl5y671jddl21-wofi-pass-24.1.0 \
  /nix/store/2jfnb7pvqj5zn78zbwsizlsgfkglpzzk-dmenu-wayland-0-unstable-2023-05-18 \
  /nix/store/c63zf12jwxxnbjrck1w6ghmbwvlkc5cf-dmenu-wayland-0-unstable-2023-05-18-man \
  /nix/store/w5plq3j06ap9waqs2cvgyw7ckxqxhkxn-flowtime-6.5 \
  /nix/store/wnv6wd6ch4rb9zph23rnq0jnvbhqwqnl-password-store-1.7.4 \
  /nix/store/zy1kk89sgjhwbgmljhhs56ryaxxvijgw-linyaps-1.14.4
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- dmenu-wayland
- linyaps
- pass-wayland
- wofi-pass
- flowtime
- sticky-notes

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- dmenu-wayland
- pass-wayland
- linyaps
- wofi-pass
- sticky-notes
- flowtime
