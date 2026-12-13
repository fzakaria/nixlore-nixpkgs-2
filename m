From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] weechat: 4.10.5 -> 4.10.6
Date: Sun, 13 Dec 2026 18:03:44 +0000
Message-ID: <601935.c7677422928@nixpkgs.nixlore.dev>
In-Reply-To: <601935@nixpkgs.nixlore.dev>
References: <601935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601935#issuecomment-7677422928
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601935 --tests`
Commit: [`2448597700a1197dd6b9d18f8b11cd9fe72cec82`](https://github.com/NixOS/nixpkgs/commit/2448597700a1197dd6b9d18f8b11cd9fe72cec82) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2448597700a1197dd6b9d18f8b11cd9fe72cec82..pull/601935/head))
Merge: [`c5323c4034f7d7b82187e3f3b9061241f22f4294`](https://github.com/NixOS/nixpkgs/commit/c5323c4034f7d7b82187e3f3b9061241f22f4294)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/49140187990/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/hpndv9pmwqrm48bnvkw7fwqi5kmzrh67-weechat-4.10.6-tcl \
  /nix/store/9lax4ga64ds6vgda6zamdkcg7q3rl84y-weechat-4.10.6-ruby \
  /nix/store/2wlbadjl6ckn183ji9059m84niy0fjz8-weechat-4.10.6 \
  /nix/store/gjviqma9yznmg33sch2cq2aha1602r4j-weechat-4.10.6-perl \
  /nix/store/q4z3zmigmyc7ix7mxhgr68gkkzr22gk9-weechat-4.10.6-lua \
  /nix/store/s00ff92yvm97h3qbz3xm3wm2z2yh0l5s-weechat-4.10.6-php \
  /nix/store/rg9i2w4iidm3rw98rjvb6rsh9g11f2vp-weechat-matrix-rs-test-load \
  /nix/store/ls6ib25h7f437sz3ggc9m0g0p1w4makd-weechat-4.10.6-man \
  /nix/store/50xr6palv39gh8arcd5fppvanav2cy1a-weechat-bin-env-4.10.6 \
  /nix/store/8rhgb0mqx2wig9p82vn6cslbnhzapsyf-weechat-matrix-rs-0-unstable-2025-10-09 \
  /nix/store/32zjh7xnc26ry97dpgya4rgwyl8h7i72-weechat-4.10.6-guile \
  /nix/store/if73wwl3r18p2r9hvx3fwms2mwhdrbwm-weechat-4.10.6-python
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/nriq86xcmlbh1fydlcimr1h7z4srpics-weechat-4.10.6-ruby \
  /nix/store/dzl5bmznifnl9jack7zm5aqqr8wa05z6-weechat-4.10.6-perl \
  /nix/store/cpzraqzxvjh59nynwzsjpa5v4mwnrr8w-weechat-4.10.6-php \
  /nix/store/ias1ljqz47723s66i1ba5gg888x3alvz-weechat-4.10.6-man \
  /nix/store/j83y5wrj055wz38vkf3v086g4q0c0c3q-weechat-bin-env-4.10.6 \
  /nix/store/yp78cyrz0wf4d1dhf9xs1qdyggsnri56-weechat-matrix-rs-0-unstable-2025-10-09 \
  /nix/store/dckvwnwkyw03vaxh6maw72ljl2w398di-weechat-4.10.6-tcl \
  /nix/store/r820ry5360wr2gw02vqy39q0jy1ngf27-weechat-4.10.6-python \
  /nix/store/8971parfxi2ijrq5a68qadx47k0a8l3y-weechat-matrix-rs-test-load \
  /nix/store/1zkr6w3pw92xpxsf0l32mmi2q8i18wz5-weechat-4.10.6-lua \
  /nix/store/jf0jsnq7pmp7z1md7anp1yyyjc3ncmxh-weechat-4.10.6 \
  /nix/store/fmw8y500fdip84gwdk055rj9x757h2vk-weechat-4.10.6-guile
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/m3mridc3amn6qa924pbj2gy4avrf42y0-weechat-4.10.6 \
  /nix/store/ka7fbl4r2s1h1kh5hk0099cck99n63g2-weechat-4.10.6-guile \
  /nix/store/yrrz0jz6cx0i8vb03mn7n471cznf9v9l-weechat-bin-env-4.10.6 \
  /nix/store/ng4wcmbkqlhz3gjhqzy1ihzwl9dyp6kw-weechat-4.10.6-perl \
  /nix/store/wzqfhsb71b2mdfkwidcp06af3hkr38r3-weechat-matrix-rs-test-load \
  /nix/store/a3gfjpmnlwrn1ddm1ncr9h8nv2dbpicv-weechat-4.10.6-python \
  /nix/store/vg70hmln1rskp7prm7fa4l99fc6r3j7q-weechat-4.10.6-ruby \
  /nix/store/12gv1q7k8bc957v28cb085s7f596pbjz-weechat-4.10.6-lua \
  /nix/store/dyz9yf83wz1j9n8s2nimy0qnc7v1znxs-weechat-4.10.6-man \
  /nix/store/h8jgas1kdlidi1frdfv97lbjjngbmwgx-weechat-4.10.6-tcl \
  /nix/store/nk8qmvabaza3q21qil521g2ah9j9rdq9-weechat-matrix-rs-0-unstable-2025-10-09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/k2ri4airvfidagbzhxpm1vd7yakbkf7x-weechat-bin-env-4.10.6 \
  /nix/store/qizing0cm3sfg81p2x5cgb0s5k56r8ns-weechat-4.10.6-perl \
  /nix/store/5y9840x9gl6a8zsicwn9fh889y1bbri7-weechat-4.10.6-guile \
  /nix/store/isg4n402kzln25yf55xfm793iv3yfnpz-weechat-4.10.6-man \
  /nix/store/gn762bdq9fhrs039biv72069pd0blly7-weechat-4.10.6-tcl \
  /nix/store/24lf9lglgmlrpzidzn2krd2scyyc67ly-weechat-matrix-rs-0-unstable-2025-10-09 \
  /nix/store/iifx409i0pdj7ds1n1iv76w4zqadygan-weechat-4.10.6-python \
  /nix/store/1zyxx5acs5mndi7gcayzkm67z34jnfl3-weechat-4.10.6-ruby \
  /nix/store/iv5kj5qhd6hdv20dk7m5b8pqsvfdz1fh-weechat-matrix-rs-test-load \
  /nix/store/9vw7mjwnlvz1kakdqnm2ymfgdn7cx0bw-weechat-4.10.6 \
  /nix/store/61hl90ld0v1wi6d03hvw2hrba6b1kq40-weechat-4.10.6-lua
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-unwrapped
- weechat-matrix-rs

---
### `aarch64-linux`
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-unwrapped
- weechat-matrix-rs

---
### `x86_64-darwin` (sandbox = false)
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-matrix-rs
- weechat-unwrapped

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-matrix-rs
- weechat-unwrapped
