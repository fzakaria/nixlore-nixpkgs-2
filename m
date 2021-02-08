From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage: reimplement as hooks
Date: Mon, 08 Feb 2021 21:34:56 +0000
Message-ID: <112438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112438
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To support polyglot packages, it is important that all languages/frameworks are supported through hooks instead of language/framework-specific builders that do not compose.

`buildPythonPackage` is essentially just a list of hooks. Same nowadays for Qt's `mkDerivation`.

This is important if we want to cleanly support maturin/setuptools-rust in Nixpkgs https://github.com/NixOS/nixpkgs/issues/83614.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112438
