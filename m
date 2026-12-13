From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: pass every propagatedBuildInputs element to buildPythonPath
Date: Sun, 13 Dec 2026 13:27:14 +0000
Message-ID: <601685.c7673141993@nixpkgs.nixlore.dev>
In-Reply-To: <601685@nixpkgs.nixlore.dev>
References: <601685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601685#issuecomment-7673141993
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601685`
Commit: [`a8b51d9b128fc296923747453a1e529502e2eec7`](https://github.com/NixOS/nixpkgs/commit/a8b51d9b128fc296923747453a1e529502e2eec7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a8b51d9b128fc296923747453a1e529502e2eec7..pull/601685/head))
Merge: [`87d7ce7ef6e49996ea18b3c8d591dc8a0def61b6`](https://github.com/NixOS/nixpkgs/commit/87d7ce7ef6e49996ea18b3c8d591dc8a0def61b6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49093491344/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w7mlck6myk2lfmhk93s1y3l69f3qm367-vscode-extension-ms-python-python-2026.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sbnc3mabysbhyclsv6xxy0fdgx70s56x-vscode-extension-ms-python-python-2026.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r3dyrmhvh9px303nsvx2sfa3qcm12nsl-vscode-extension-ms-python-python-2026.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-python.python

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-python.python

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ms-python.python
