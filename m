From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracee: enable structuredAttrs to keep GO_DEBUG_FLAG in one word
Date: Sun, 13 Dec 2026 09:53:14 +0000
Message-ID: <601699.c7670086691@nixpkgs.nixlore.dev>
In-Reply-To: <601699@nixpkgs.nixlore.dev>
References: <601699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601699#issuecomment-7670086691
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601699`
Commit: [`c6dd316b0d35c15ba0d247256055bd737df68575`](https://github.com/NixOS/nixpkgs/commit/c6dd316b0d35c15ba0d247256055bd737df68575) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6dd316b0d35c15ba0d247256055bd737df68575..pull/601699/head))
Merge: [`7c84f2d8f68709c63333b56a905025d1c5fb920e`](https://github.com/NixOS/nixpkgs/commit/7c84f2d8f68709c63333b56a905025d1c5fb920e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49094789149/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/74n413bdaasvca8z1zgrj3699p75xskr-tracee-0.23.2-lib \
  /nix/store/30z9spm5ik2rg2yaa2mhg4hcq556ngmr-tracee-0.23.2-share \
  /nix/store/aidf03j8j69nxrk4j0bkvcmyj9g4brr4-tracee-0.23.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mwckpmwad4ivqplp56v12zdy19laxf70-tracee-0.23.2 \
  /nix/store/p8mi2hzbwcghj2qw0j006vhs3pz71as3-tracee-0.23.2-lib \
  /nix/store/prnx2p53sysva0v42ppjncgfpy6mxmvi-tracee-0.23.2-share
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tracee

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tracee
