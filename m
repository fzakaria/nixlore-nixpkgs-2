From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging Request: Electrs (Electrum Personal Server implemented in Rust)
Date: Thu, 16 Dec 2021 04:53:24 +0000
Message-ID: <150928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150928
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Electrs is a version of the [Electrum Personal Server](https://github.com/NixOS/nixpkgs/issues/150927) written in Rust.  NixOS already has the Electrum Bitcoin wallet in nixpkgs, but Electrum can't connect to a local Bitcoin full node on its own.  It needs a server like EPS or Electrs to do so.  Using a local full node improves both privacy, and performance of some operations like chain search.

**Metadata**

* homepage URL: https://github.com/romanz/electrs
* source URL: https://github.com/romanz/electrs
* license: MIT
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150928
