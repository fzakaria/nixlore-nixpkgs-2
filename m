From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gearboy: pass every makeFlags element to make bundle
Date: Sun, 13 Dec 2026 13:34:10 +0000
Message-ID: <601688.c7673243159@nixpkgs.nixlore.dev>
In-Reply-To: <601688@nixpkgs.nixlore.dev>
References: <601688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601688#issuecomment-7673243159
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601688`
Commit: [`4ab1cce97b93b330999a551d8063b663ca3f7101`](https://github.com/NixOS/nixpkgs/commit/4ab1cce97b93b330999a551d8063b663ca3f7101) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ab1cce97b93b330999a551d8063b663ca3f7101..pull/601688/head))
Merge: [`8bb53c498e0395e519da9268f217339dd0631769`](https://github.com/NixOS/nixpkgs/commit/8bb53c498e0395e519da9268f217339dd0631769)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49093723767/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gfcs2vqgl8vmxzldxlpf00m4pqsqrzyy-gearboy-3.8.23
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gearboy
