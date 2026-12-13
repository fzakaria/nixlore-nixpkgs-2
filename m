From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socket-vmnet: pass every makeFlags element to make install
Date: Sun, 13 Dec 2026 13:30:46 +0000
Message-ID: <601690.c7673192836@nixpkgs.nixlore.dev>
In-Reply-To: <601690@nixpkgs.nixlore.dev>
References: <601690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601690#issuecomment-7673192836
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601690`
Commit: [`6456db9d51b431f09cd76351acbbcafde6404727`](https://github.com/NixOS/nixpkgs/commit/6456db9d51b431f09cd76351acbbcafde6404727) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6456db9d51b431f09cd76351acbbcafde6404727..pull/601690/head))
Merge: [`6d3b3f1829e6608c645f31bc33bfff62b9a71aa6`](https://github.com/NixOS/nixpkgs/commit/6d3b3f1829e6608c645f31bc33bfff62b9a71aa6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49093840236/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6g9jlkbr2i5bfxbpwdwkjb6q1xmc9aqr-socket-vmnet-1.2.2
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

- socket-vmnet
