From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sip4: flatten pythonImportsCheck
Date: Sun, 13 Dec 2026 13:47:44 +0000
Message-ID: <601703.c7673442346@nixpkgs.nixlore.dev>
In-Reply-To: <601703@nixpkgs.nixlore.dev>
References: <601703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601703#issuecomment-7673442346
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601703`
Commit: [`dbe4cf71992d912a4b93470359c9cd724b08f8a5`](https://github.com/NixOS/nixpkgs/commit/dbe4cf71992d912a4b93470359c9cd724b08f8a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbe4cf71992d912a4b93470359c9cd724b08f8a5..pull/601703/head))
Merge: [`74be443d015f183acb5aebb646ca32a72995bf4c`](https://github.com/NixOS/nixpkgs/commit/74be443d015f183acb5aebb646ca32a72995bf4c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49095029711/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/islrshr506m4wg16f8bznddnxfp3a2a7-python3.14-sip-4.19.25 \
  /nix/store/pix2gga16ikrxj0pc739ynp4j1ws1ywj-python3.13-sip-4.19.25 \
  /nix/store/hrc6m6fskh6111n19jmfbnn31xlgbk4z-python3.14-libsavitar-4.12.0 \
  /nix/store/ywg9wdf9gldqdrwrblgagh0cpkfzpksr-python3.13-libsavitar-4.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j15xlvdvyk39bixyha2f7z96xgxjmnsl-python3.13-libsavitar-4.12.0 \
  /nix/store/76g82239hc6yaib2f58c6a4k03mnszkn-python3.14-sip-4.19.25 \
  /nix/store/q72lw7izvri47mr9frjzh7m5cafd7ihw-python3.13-sip-4.19.25 \
  /nix/store/m37y7pgnam6c6rv7aaa5zkn676zqz32z-python3.14-libsavitar-4.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/47hhsidmcllwbi01h8y8yhljllp2yf0x-python3.13-sip-4.19.25 \
  /nix/store/mp27lcakpvq7851p2r1xhy964rjk4p8s-python3.13-libsavitar-4.12.0 \
  /nix/store/xx913hwpxnxqm11a8idyn3vadf559l50-python3.14-libsavitar-4.12.0 \
  /nix/store/bb1zij77i430dg9hw0dnm1dxz8i9fkkg-python3.14-sip-4.19.25
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.sip4
- python314Packages.sip4
- python313Packages.libsavitar
- python314Packages.libsavitar

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.sip4
- python314Packages.sip4
- python314Packages.libsavitar
- python313Packages.libsavitar

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.libsavitar
- python313Packages.sip4
- python314Packages.libsavitar
- python314Packages.sip4
