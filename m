From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] xfr: 0.15.0 -> 0.15.1
Date: Sun, 13 Dec 2026 17:06:36 +0000
Message-ID: <601928.c7676538353@nixpkgs.nixlore.dev>
In-Reply-To: <601928@nixpkgs.nixlore.dev>
References: <601928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601928#issuecomment-7676538353
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601928`
Commit: [`b0fd5a5bf148fb2ec3b4538290871481d359f02e`](https://github.com/NixOS/nixpkgs/commit/b0fd5a5bf148fb2ec3b4538290871481d359f02e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0fd5a5bf148fb2ec3b4538290871481d359f02e..pull/601928/head))
Merge: [`9aefe80054c348f23836dd0c969b4ce49eaca9ba`](https://github.com/NixOS/nixpkgs/commit/9aefe80054c348f23836dd0c969b4ce49eaca9ba)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/49136545354/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/7n14zwpx9nr8s4salj3ddrlb5sgfcpj3-xfr-0.15.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/w96z4zdrnil38hpfmyzz2gw9lga69b9x-xfr-0.15.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- xfr

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- xfr

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
