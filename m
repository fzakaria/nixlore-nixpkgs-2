From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] git-reparent, git-secrets, git-test, git-vendor and 3 more: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 05:34:44 +0000
Message-ID: <601255.c7666801431@nixpkgs.nixlore.dev>
In-Reply-To: <601255@nixpkgs.nixlore.dev>
References: <601255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601255#issuecomment-7666801431
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601255`
Commit: [`879dc4a69bcc533cfb8949d5b0197923201516c1`](https://github.com/NixOS/nixpkgs/commit/879dc4a69bcc533cfb8949d5b0197923201516c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/879dc4a69bcc533cfb8949d5b0197923201516c1..pull/601255/head))
Merge: [`499a900c5be0ec5fa6e2a656f407c534677e0485`](https://github.com/NixOS/nixpkgs/commit/499a900c5be0ec5fa6e2a656f407c534677e0485)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48973542350/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/azh0ayqarpsnw58ranhgf79rdcswqvnv-git-vendor-1.3.0 \
  /nix/store/bz8rz6cckdy1priss03ph261iqklx3c0-git-secrets-1.3.0 \
  /nix/store/i2hbm17213qj90375ms3raqh9jxi1hrr-transcrypt-2.3.2 \
  /nix/store/fannswzj1njwk4b4ky1vayvqldm3j285-git-test-1.0.4 \
  /nix/store/jxf7pakikjzp0jcmx0ml20jp7cnbfc38-hydra-0-unstable-2026-12-03 \
  /nix/store/i1gnnmaiargc7hlm7x2jy48j8hih7h00-git-vendor-1.3.0-man \
  /nix/store/l7zhwh4zqpag6mzpjnv1hc50k9pzp38a-git-reparent-0-unstable-2017-09-03 \
  /nix/store/m1l6f488bdfs6hzrg49mprqr7mwcmvxw-git-vendor-1.3.0-doc \
  /nix/store/96k8lfda6v0av0if33rlq1xwrf8qpwws-hydra-0-unstable-2026-12-03-doc \
  /nix/store/p37nrx6k4xsq1nymvdf5wa7k9isc80pm-topgit-0.19.14 \
  /nix/store/blrnydi4wp2zwylpaf3328qsjm8ic03s-gitflow-1.12.3 \
  /nix/store/sxc0vx2f7p3mm6jmm372n1slnn9wqbhi-git-vendor-1.3.0-bin
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lkd3ywbj77hbqhfxx3vpgl73hrxq0f53-hydra-0-unstable-2026-12-03-doc \
  /nix/store/prwb0ksn1ipa4kjk09h20abgd699z7yf-hydra-0-unstable-2026-12-03 \
  /nix/store/8r5d441mxbvcbrjs7hwdmm4rb8v4fxgs-git-secrets-1.3.0 \
  /nix/store/ljifbfhqzd0bjyg7hix3djzwzp0qw452-git-test-1.0.4 \
  /nix/store/9pcbdpa6aph0ps4d7gqvsl3227chya3q-git-vendor-1.3.0 \
  /nix/store/nqbrxaqq6a2sn53p0hx6pbz4hqqdlzpl-git-reparent-0-unstable-2017-09-03 \
  /nix/store/s1laakpcr6ahn3vdbzd0qfxlvspjdclv-transcrypt-2.3.2 \
  /nix/store/n5kh6lsi92chw8501rinlayyi4a1aan5-topgit-0.19.14 \
  /nix/store/p2zsz5hpk7s71xrdx6y8k64wj0rm5agi-git-vendor-1.3.0-bin \
  /nix/store/gjxzqgbsrxm698fskkfx311pwa5ppajr-git-vendor-1.3.0-doc \
  /nix/store/sgzky2chsi8k3igcsc86v5fjq9v4x4cq-gitflow-1.12.3 \
  /nix/store/d3fxvcwgd1b6zdx95dx0njvjrm8mhdx2-git-vendor-1.3.0-man
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p6yaq6w5krgqpwzxrz2hwidapnsibhhg-gitflow-1.12.3 \
  /nix/store/d16ai8nnyhpzyvxi0j896n5fz5aldlm8-transcrypt-2.3.2 \
  /nix/store/4dip1s6ifzl319gnkrr3pdyr9aw2nv3p-git-vendor-1.3.0-doc \
  /nix/store/3y9gdaiammhrnb4793nnk4r1rd2rgkxq-git-vendor-1.3.0 \
  /nix/store/fcyrvirsncq9pf6fqrmj8hlmkcc88vj3-git-vendor-1.3.0-bin \
  /nix/store/0qjkf2wf1m9gl2l2vh61ksrpbd6l76bf-git-vendor-1.3.0-man \
  /nix/store/cwdgm7bccxljjnxmjm51l4q64m1az04a-git-reparent-0-unstable-2017-09-03 \
  /nix/store/prgspy5nzxsqzhap8f2n4cakgraq3bli-git-secrets-1.3.0 \
  /nix/store/x9bhmq283s9d8859bhf9qmv8lwy0kqfp-git-test-1.0.4 \
  /nix/store/vbzfzryfsj07fad02knsvaw8v9cwrbh3-topgit-0.19.14
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- git-secrets
- git-vendor
- gitflow
- git-test
- top-git
- git-reparent
- transcrypt
- hydra

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- git-secrets
- git-vendor
- gitflow
- git-reparent
- top-git
- git-test
- transcrypt
- hydra

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- git-reparent
- git-secrets
- git-test
- git-vendor
- gitflow
- top-git
- transcrypt
