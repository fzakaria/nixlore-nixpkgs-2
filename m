From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disktree: skip test that fails on ZFS builders
Date: Sun, 13 Dec 2026 00:26:48 +0000
Message-ID: <599553.c7662805630@nixpkgs.nixlore.dev>
In-Reply-To: <599553@nixpkgs.nixlore.dev>
References: <599553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599553#issuecomment-7662805630
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9836441`](https://github.com/Defelo/nixpkgs-review-gha/commit/98364414f134a272db65a6347e646c8afd1573ee))

Command: `nixpkgs-review pr 599553`
Commit: [`d8ac921d29ddfbee92215beac496589b9188c689`](https://github.com/NixOS/nixpkgs/commit/d8ac921d29ddfbee92215beac496589b9188c689) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8ac921d29ddfbee92215beac496589b9188c689..pull/599553/head))
Merge: [`a92a797ca5ba4c71af65d09021fb691d13a533e8`](https://github.com/NixOS/nixpkgs/commit/a92a797ca5ba4c71af65d09021fb691d13a533e8)

Triggered by @kleinbem (1173376)
Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/49044602828/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/23b6q5l4z0vx7jlh9s0xd8r8hacc40cz-disktree-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/1ng3d6nwcl5f7ylq41vaisyxz95ad40d-disktree-1.5.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- disktree

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- disktree

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
