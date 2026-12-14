From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa-onnx: 1.13.8 -> 2.0.4
Date: Mon, 14 Dec 2026 03:52:02 +0000
Message-ID: <594460.c7686976767@nixpkgs.nixlore.dev>
In-Reply-To: <594460@nixpkgs.nixlore.dev>
References: <594460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594460#issuecomment-7686976767
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 594460`
Commit: [`96c974f4f88b640d2375ea3dfd46dca6f9652ed3`](https://github.com/NixOS/nixpkgs/commit/96c974f4f88b640d2375ea3dfd46dca6f9652ed3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96c974f4f88b640d2375ea3dfd46dca6f9652ed3..pull/594460/head))
Merge: [`ceb74023fb98210ff8d2540b4b924b30cbaeccee`](https://github.com/NixOS/nixpkgs/commit/ceb74023fb98210ff8d2540b4b924b30cbaeccee)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/49199137274/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/ilrd0b6vi71w2iw1r4i43qnddmb3la2k-python3.13-sherpa-onnx-2.0.4 \
  /nix/store/30ndj6llzi47r74pr75p2w4bfyb98fbw-nixpkgs-manual-27.05 \
  /nix/store/8676gd6jrnmicawl0ga8r9mkg28sdsqs-python3.14-sherpa-onnx-2.0.4 \
  /nix/store/qjc41d4jw2ngsnxx79rmqaizr6na412g-sherpa-onnx-2.0.4-python \
  /nix/store/9lmjlqzdpbhgl9f5vwghx8f4a6vlf9mg-frigate-0.18.4 \
  /nix/store/jkmlv7gg8qnk8q2p4i6k0sxvvz9zakfz-sherpa-onnx-2.0.4 \
  /nix/store/4jk8pl07ih7jn6cyv2qn402xvgrjw5p8-sherpa-onnx-2.0.4-debug \
  /nix/store/i5mksnfkcb0xq0ws53kbcs9yrqq3drz7-fcitx5-vinput-2.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/pyna4czxxinyqng2hz27yhwjhdbc933w-nixpkgs-manual-27.05 \
  /nix/store/5j93jia0xbl4jlq9m7lsav3msjshj2pp-sherpa-onnx-2.0.4-debug \
  /nix/store/8ba6qb3wyxcigczbm424j0qqbhz02hq5-sherpa-onnx-2.0.4-python \
  /nix/store/l69ps0aqgkbs2p1i50lhsxrmjrc8spq5-frigate-0.18.4 \
  /nix/store/hyj02b8lv685fgcd2blcr22dv4avfgn0-sherpa-onnx-2.0.4 \
  /nix/store/h26nqr7p9gkvggfn4zd1nvdvcggw5ld4-fcitx5-vinput-2.5.0 \
  /nix/store/55jnc1kj6kdfcvd2n4dcl74p4iljayqp-python3.14-sherpa-onnx-2.0.4 \
  /nix/store/0hrj9zp4kjsfa53cqyanc1gibrmysncf-python3.13-sherpa-onnx-2.0.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/a5kz93ndj6cvwmigrnsrz9h8788w06zg-python3.14-sherpa-onnx-2.0.4 \
  /nix/store/kvqrwx4g5lpilsnndhrmww92j57fkmia-sherpa-onnx-2.0.4-python \
  /nix/store/6qaml5pr7zvh7c2m8wm6x1v8r5gkvcaj-nixpkgs-manual-27.05 \
  /nix/store/j459k2rp8nzms2xfcqcs8fjijjhi4pm8-sherpa-onnx-2.0.4 \
  /nix/store/yzhjlihis6c5gsa37rx4kv4vq5bb76pi-python3.13-sherpa-onnx-2.0.4
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 6 packages built:

- nixpkgs-manual
- python313Packages.sherpa-onnx
- python314Packages.sherpa-onnx
- sherpa-onnx
- fcitx5-vinput
- frigate

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 6 packages built:

- nixpkgs-manual
- fcitx5-vinput
- python314Packages.sherpa-onnx
- sherpa-onnx
- python313Packages.sherpa-onnx
- frigate

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- nixpkgs-manual
- python313Packages.sherpa-onnx
- python314Packages.sherpa-onnx
- sherpa-onnx
