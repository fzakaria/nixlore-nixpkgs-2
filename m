From: "carletes" <carletes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jsonnet on darwin-aarch64
Date: Mon, 26 Jun 2023 11:31:39 +0000
Message-ID: <239912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239912
X-GitHub-Login: carletes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot install `jsonnet` on my Apple M1 PowerBook any more (potentially due to #236510?)

I'm tracking `github:nixos/nixpkgs/nixos-unstable` (commit 1c9db9710cb23d60570ad4d7ab829c2d34403de3)

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build `jsonnet`

### Build log

Here's the output of [nix log /nix/store/irgdrximyp1lzsxwkadiqzwzq40l0ffr-jsonnet-0.20.0.drv](https://gist.github.com/carletes/a1c2bf92432a6500944a5131f064bbcc)

### Notify maintainers

@benley @copumpkin

### Metadata

```console
[user@system:~]$ nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `not found`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239912
