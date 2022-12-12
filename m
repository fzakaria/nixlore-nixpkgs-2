From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Changes to the git package trigger to many rebuilds
Date: Mon, 12 Dec 2022 16:28:42 +0000
Message-ID: <205804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205804
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

See i.e. https://github.com/NixOS/nixpkgs/pull/205682; 5000+ on Linux and Darwin.

Why?

@SuperSandro2000 pointed out one reason which is that nearly all rust packages depend on git via `buildRustPackage`: https://github.com/NixOS/nixpkgs/blob/d2578f1dacedb207649a590459f91bf66158637a/pkgs/build-support/rust/build-rust-package/default.nix#L118-L126

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205804
