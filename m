From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rust: add support for `wasm32-unknown-unknown`
Date: Wed, 20 Oct 2021 17:23:12 +0000
Message-ID: <142389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142389
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running [`wasm-pack build --target web`](https://github.com/nitnelave/lldap/blob/main/app/build.sh) errors out:
```
[INFO]: Checking for the Wasm target...
Error: wasm32-unknown-unknown target not found in sysroot: "/nix/store/sw7kr9clh3y3rpghgh50j023nbnwqz9i-rustc-1.55.0"

Used rustc from the following path: "/nix/store/sw7kr9clh3y3rpghgh50j023nbnwqz9i-rustc-1.55.0/bin/rustc"
It looks like Rustup is not being used. For non-Rustup setups, the wasm32-unknown-unknown target needs to be installed manually. See https://rustwasm.github.io/wasm-pack/book/prerequisites/non-rustup-setups.html on how to do this.
```

From `Nix/NixOS` on `matrix`:
> Alyssa Ross
> aanderse: it looks like we don't actually support wasm32-unknown-unknown in Nixpkgs, from what I can tell, only wasm32-unknown-wasi.

Any and all help is much appreciated.

Motivation: https://github.com/NixOS/nixpkgs/issues/142275

ping @alyssais @K900

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142389
