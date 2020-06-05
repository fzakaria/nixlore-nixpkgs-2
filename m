From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildRustPackage` needs improving or replacing - abuse of fixed-output derivations, etc.
Date: Fri, 05 Jun 2020 19:19:45 +0000
Message-ID: <89563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89563
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current issues with `rustPlatform.buildRustPackage`:

* Abuses fixed-output derivations: https://github.com/NixOS/nix/issues/2270
* Should `cargo test` always run against debug, or the value of `buildType`

Candidates:

* `buildRustCrate` with https://github.com/kolloch/crate2nix
* https://github.com/nmattia/naersk
* https://github.com/edolstra/import-cargo
  * POC & needs flakes atm

---

Comment below changes/additions that can be made to this issue, or edit this issue directly

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89563
