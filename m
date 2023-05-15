From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: neomutt
Date: Mon, 15 May 2023 18:49:27 +0000
Message-ID: <232074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232074
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix run github:NixOS/nixpkgs/master#neomutt` on darwin aarch64

### Build log
see https://github.com/NixOS/nixpkgs/runs/13454777089

### Additional context

Since https://github.com/NixOS/nixpkgs/pull/231638 neomutt is broken on darwin-aarch64. See the CI output: https://github.com/NixOS/nixpkgs/runs/13454777089

Tangent: is it normal that a failing CI build wasn't marked as a failed check, but rather just ignored?

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.4.0, macOS 13.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(user): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/hnvgbhbvd5mq8fzppw22ifrcnngd3fqc-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232074
