From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: 4.10.5 -> 4.10.6
Date: Sun, 13 Dec 2026 17:13:31 +0000
Message-ID: <601926.c7676646321@nixpkgs.nixlore.dev>
In-Reply-To: <601926@nixpkgs.nixlore.dev>
References: <601926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601926#issuecomment-7676646321
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601926 --tests`
Commit: [`66e9a6e77afcaa0f90b060a5ea819c5d461df3e5`](https://github.com/NixOS/nixpkgs/commit/66e9a6e77afcaa0f90b060a5ea819c5d461df3e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/66e9a6e77afcaa0f90b060a5ea819c5d461df3e5..pull/601926/head))
Merge: [`f79646d7ef552eadd61c0b7864bf488e8d1fb0bd`](https://github.com/NixOS/nixpkgs/commit/f79646d7ef552eadd61c0b7864bf488e8d1fb0bd)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/49136423517/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/hkv1zvm9czyaa1iasz5fkwfk69z5h9wz-weechat-4.10.6-tcl \
  /nix/store/q5mb4b0gmvk3km09g9kzbhngrx3ydbmx-weechat-4.10.6-ruby \
  /nix/store/jgvrm95zqshr4ln3l29fc6axd18irf4i-weechat-4.10.6 \
  /nix/store/fslyk8pmf3z35zz6brp3zp95gi8pprm6-weechat-4.10.6-perl \
  /nix/store/hri1713qj2dx41m5acrllmmwdi380sis-weechat-4.10.6-lua \
  /nix/store/0clnmik50g85cryj962dicqlv3rdgld4-weechat-4.10.6-php \
  /nix/store/8fgkdyklsayrw9g97af49iwsgh3c4vk4-weechat-matrix-rs-test-load \
  /nix/store/jl06wmkrbv2rjx0zzb38f3qd6xmiq4qw-weechat-4.10.6-man \
  /nix/store/azdcssy3dipn699acgjmn0jrpsckp597-weechat-bin-env-4.10.6 \
  /nix/store/xnjhdrrlnm6pzdrbab8ay10gb4299pqw-weechat-matrix-rs-0-unstable-2026-07-16 \
  /nix/store/z1za04sk01ljdvi3wygrggmfzr6hlfxk-weechat-4.10.6-guile \
  /nix/store/j22hpxd2mh1hkfv94krxs7pa9a80nbn0-weechat-4.10.6-python
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/h40sk2syjrvm84kawjzvlxmjg44nxyfz-weechat-4.10.6-ruby \
  /nix/store/cb8nczy16fabdx1j7l65wdr5hdpv1yd3-weechat-4.10.6-perl \
  /nix/store/dp438cfdajaxb6c50492zaz2dx4312wa-weechat-4.10.6-php \
  /nix/store/cv3589hm0nbhhv83043lz13d79467cjy-weechat-4.10.6-man \
  /nix/store/cnvmnfpa0vplx7k47vjhayylkrbgp6lw-weechat-bin-env-4.10.6 \
  /nix/store/15d1vs1l8b6i5kbn2y3vqjhc8adrb03v-weechat-matrix-rs-0-unstable-2026-07-16 \
  /nix/store/kns232xyzklkywjzz6ckm7jp9hf7ph84-weechat-4.10.6-tcl \
  /nix/store/xzzcp05kqdjzd340n24kag6zb5hk76h3-weechat-4.10.6-python \
  /nix/store/f6cd57nkgw35cwz5npybkj0v0qax3wss-weechat-matrix-rs-test-load \
  /nix/store/z1bbg8j5njhjf9wbh55909qlmgnxaa8x-weechat-4.10.6-lua \
  /nix/store/k6csi6ffphprg6d4sf2v4gxr92r2knxl-weechat-4.10.6 \
  /nix/store/k9bp9qr55bhqn6w0afy3cxxi7zqvlzld-weechat-4.10.6-guile
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/6bqxj2kb0d3yldvia5m2rw3qqh6j85y2-weechat-bin-env-4.10.6 \
  /nix/store/j26f37jbhjs83lznzk1s5c6pcnnsk7zz-weechat-4.10.6-perl \
  /nix/store/kvkdxlbjidx5idwh8hv9zyf9yjakq0in-weechat-4.10.6-guile \
  /nix/store/qf6lf378pzxdxyy5z9pxvbwbyzcm9djh-weechat-4.10.6-man \
  /nix/store/vsqkqp0qj70v12yax174rp1xp1xwkgq9-weechat-4.10.6-tcl \
  /nix/store/ysf5dk7nkzkvrafnbwgx0vzzj73gm0nr-weechat-matrix-rs-0-unstable-2026-07-16 \
  /nix/store/wksqqagll6wdf48nx1313wzbp44scli4-weechat-4.10.6-python \
  /nix/store/vfaiv06kqzknd0wfdsg1zdm51wc6igdv-weechat-4.10.6-ruby \
  /nix/store/1qnx0gia79jfn4v0f7m02v73p45lyxp1-weechat-matrix-rs-test-load \
  /nix/store/zq6scgzipq9pls1gic2cj5lv9w3lgjhs-weechat-4.10.6 \
  /nix/store/jsmcy1dkr0jnnqk15ixikii766xgn1r4-weechat-4.10.6-lua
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
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-matrix-rs
- weechat-unwrapped
