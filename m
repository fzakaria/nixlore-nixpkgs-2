From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clapgrep, synchrony, tomboy-ng, wikiman, x16: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 00:26:58 +0000
Message-ID: <601204.c7662807779@nixpkgs.nixlore.dev>
In-Reply-To: <601204@nixpkgs.nixlore.dev>
References: <601204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601204#issuecomment-7662807779
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601204`
Commit: [`5d8ce6e2c56d3189b403a8fca9f43690fcb8c36b`](https://github.com/NixOS/nixpkgs/commit/5d8ce6e2c56d3189b403a8fca9f43690fcb8c36b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d8ce6e2c56d3189b403a8fca9f43690fcb8c36b..pull/601204/head))
Merge: [`39b51b8b42289dc4caacd8c8cd4a72dfdd420bdd`](https://github.com/NixOS/nixpkgs/commit/39b51b8b42289dc4caacd8c8cd4a72dfdd420bdd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48956926112/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r0gz7rq19sx1xvm5wx2spk3yq6w0y5zh-run-x16-49 \
  /nix/store/96dp985a1fl8b1ksgi3x5vgzpcg5hx7y-clapgrep-26.09 \
  /nix/store/qlpg6zsr8rn17swb3daflflp230qzhxd-tomboy-ng-0.42 \
  /nix/store/yj4cz0pp1s738q28c4bh767h9gqk60r5-wikiman-2.14.1 \
  /nix/store/52g7gimayd172rsvm7l083arragq51jy-synchrony-2.4.6 \
  /nix/store/ssma5f1clk8rjjqkvrb778qamqblhgyb-x16-emulator-49
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ym2wjg67fjcg1xcv2brjsip1f8lwzwmi-clapgrep-26.09 \
  /nix/store/m97f29ksmgkwl8fjjx2aqy3filx1bxzl-wikiman-2.14.1 \
  /nix/store/nbalgpn1n69bskn4ns99qb9wn1gzqcjg-synchrony-2.4.6 \
  /nix/store/lbaa4ina9g4f1ndns7h0jmjbqcaviyd6-tomboy-ng-0.42
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8rygn4x4m29ba6s0jp64aai81yl4s7z6-tomboy-ng-0.42 \
  /nix/store/znlfi3a2i83rhsan8n75yhmaayrffmpv-wikiman-2.14.1 \
  /nix/store/xs2ajkmpl84yyd7h03gaw5v57l6amg7k-synchrony-2.4.6
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- synchrony
- wikiman
- tomboy-ng
- x16 (x16-emulator)
- x16-run
- clapgrep

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- synchrony
- wikiman
- tomboy-ng
- clapgrep

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- synchrony
- tomboy-ng
- wikiman
