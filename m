From: "lstrojny" <lstrojny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use binary wrapper instead of shell wrapper for PHP
Date: Sat, 27 May 2023 13:24:21 +0000
Message-ID: <234431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234431
X-GitHub-Login: lstrojny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Uses `makeBinaryWrapper` instead of `makeWrapper` to produce a binary wrapper. This change was consciously removed from https://github.com/NixOS/nixpkgs/pull/221845, so this is the separate change.

###### Things done


- Built on platform(s)
  - [x] aarch64-darwin

- Tried the following tools/cases
  - Ran composer
  - Ran phpunit
  - Ran psalm
  - Ran phpstan
  - Started fpm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/234431
base-commit: 96a76580969ef0f45ab776d66695c5b28845ad9b
