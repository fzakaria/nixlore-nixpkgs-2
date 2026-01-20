From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 20 Jan 2026 21:42:23 +0000
Message-ID: <216245.c3775081437@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3775081437
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 216245`
Commit: `beea11b99e0ee7e9891f2273743e1a07f84156a5`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 7 packages built:

- howdy
- linux-enable-ir-emitter
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- nixosTests.simple
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- darwin.linux-builder (darwin.linux-builder-x86_64)
- nixosTests.simple

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- darwin.linux-builder
- nixosTests.simple

  :white_check_mark: 1 package built:

- darwin.linux-builder-x86_64
