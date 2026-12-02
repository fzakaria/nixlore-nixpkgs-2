From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesh-llmPlugins.openai-endpoint, mesh-llmPlugins.capsules: init; nixos/mesh-llm: add plugins option
Date: Wed, 02 Dec 2026 15:31:22 +0000
Message-ID: <583565.c7350467518@nixpkgs.nixlore.dev>
In-Reply-To: <583565@nixpkgs.nixlore.dev>
References: <583565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583565#issuecomment-7350467518
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202153122.AO9dGwIICLO7X905q_F4eJISLRNgcMIknSFdRVx1Th4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 583565`
Commit: [`058f1edd3a4c82351d35b8249d1ff3ff916408ce`](https://github.com/NixOS/nixpkgs/commit/058f1edd3a4c82351d35b8249d1ff3ff916408ce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/058f1edd3a4c82351d35b8249d1ff3ff916408ce..pull/583565/head))
Merge: [`9298bd7fa95e95716f055b0ef92bf729efd2e05a`](https://github.com/NixOS/nixpkgs/commit/9298bd7fa95e95716f055b0ef92bf729efd2e05a)

Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/46896259029, https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/46901313795

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/29qirjkdrhg6pk00mzxfa10plqhk13c2-mesh-llm-openai-endpoint-plugin-0.2.0 \
  /nix/store/kfx30hjg24rvk3pf1imn2igw0qyxjyqw-mesh-llm-capsules-plugin-0.1.23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/i2m32fs9cxw36fsssiis2jln9anflc0q-mesh-llm-openai-endpoint-plugin-0.2.0 \
  /nix/store/9adz99nshdcabjvgzcg6mg57k60q8pwp-mesh-llm-capsules-plugin-0.1.23
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/kjjkgs77jbmi0c5nbvhbsgyqyd1bdrdm-mesh-llm-capsules-plugin-0.1.23 \
  /nix/store/q1sz0mqrpac50kysywz2s41pk0lrlmwf-mesh-llm-openai-endpoint-plugin-0.2.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- mesh-llmPlugins.capsules
- mesh-llmPlugins.openai-endpoint

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- mesh-llmPlugins.capsules
- mesh-llmPlugins.openai-endpoint

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- mesh-llmPlugins.capsules
- mesh-llmPlugins.openai-endpoint
