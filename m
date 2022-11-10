From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support for building auditable rust binaries with cargo-auditable
Date: Thu, 10 Nov 2022 17:40:01 +0000
Message-ID: <200563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200563
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[cargo-auditable](https://github.com/rust-secure-code/cargo-auditable) is a tool to store the exact versions of dependencies in rust binaries and makes it easier/possible to audit the dependency tree of rust binaries. It was added to nixpkgs in #191821, and there is currently an open RFC to implement this within cargo: (https://github.com/rust-lang/rfcs/pull/2801)

Void linux recently integrated this with its build system: https://github.com/void-linux/void-packages/pull/40272, and thank you @jcgruenhage for the suggestion

- [x] `auditable` option in `buildRustPackage`
  - [x] Initial implementation https://github.com/NixOS/nixpkgs/pull/204686
  - [x] Make it the default https://github.com/NixOS/nixpkgs/pull/223320
- [ ] `auditable` option in `buildRustCrate` (Is this possible?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200563
