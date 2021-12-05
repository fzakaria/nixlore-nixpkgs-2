From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `qemu-system-x86_64` on `aarch64-darwin` using Rosetta 2?
Date: Sun, 05 Dec 2021 18:57:37 +0000
Message-ID: <148768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148768
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `aarch64-darwin`, the `qemu-system-x86_64` binary from `qemu` is an Apple Silicon binary, so presumably it's doing its own binary translation rather than using Apple's Rosetta 2.

Would it be feasible to build `qemu-system-x86_64` for Intel when the `qemu` package target platform is `aarch64-darwin`?

(I suspect it might not work with the Hypervisor framework, but it might be worth it to drop Hypervisor framework support for the user-space performance boost. At the moment, running `x86_64-linux` binaries on `aarch64-darwin` via `qemu` is painfully slow.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148768
