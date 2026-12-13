From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: run go test in checkPhase
Date: Sun, 13 Dec 2026 09:54:24 +0000
Message-ID: <601701.c7670101821@nixpkgs.nixlore.dev>
In-Reply-To: <601701@nixpkgs.nixlore.dev>
References: <601701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601701#issuecomment-7670101821
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601701`
Commit: [`df4634e3fbae4460acc5e2c2b2f10acc6bd04255`](https://github.com/NixOS/nixpkgs/commit/df4634e3fbae4460acc5e2c2b2f10acc6bd04255) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df4634e3fbae4460acc5e2c2b2f10acc6bd04255..pull/601701/head))
Merge: [`772b939b1cfebf29df16127b4beb09d0c7b3b330`](https://github.com/NixOS/nixpkgs/commit/772b939b1cfebf29df16127b4beb09d0c7b3b330)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49094912127/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nbb7xg616cgjpvz6fb0qm8rnxcxrxwa3-vinegar-1.9.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vinegar

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
