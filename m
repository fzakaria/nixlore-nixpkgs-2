From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] elmPackages: update
Date: Thu, 05 Oct 2023 13:49:03 +0000
Message-ID: <259186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259186
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- `elmPackages.*` bumps:
  - `elm-pages: 2.1.12 -> 3.0.8`
  - `elm-review: 2.10.1 -> 2.10.3`
  - `elm-language-server: 2.7.0 -> 2.7.3`

- Updated `registry.dat`;

- Update all sub-dependencies by bumping `node-packages.nix`;

- Supersedes #235300 (looks like those patches will never be upstreamed);

- Synced with update-script output.

## Things done
Successfully building these `elmPackages.*` in x86_64-linux:
```
elm
nodejs
lamdera
elm-spa
elm-xref
elm-test
elm-live
elm-json
elm-pages
elm-review
elm-format
elm-upgrade
elm-test-rs
elm-analyse
elmi-to-json
elm-coverage
elm-instrument
create-elm-app
elm-git-install
elm-doc-preview
elm-verify-examples
elm-language-server
elm-optimize-level-2
```

Tested `elm-pages` personally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/259186
base-commit: bb5e76b6d493337c80c6cd11db714fa6689573fe
