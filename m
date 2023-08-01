From: "tnxz" <tnxz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.idea-community darwin-aarch64 error
Date: Tue, 01 Aug 2023 20:42:31 +0000
Message-ID: <246639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246639
X-GitHub-Login: tnxz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`pkgs.jetbrains.idea-community` on `aarch64-darwin` (mac m1) gives an error of damaged and can't be opened

### Expected behavior
open IntelliJ-idea-community without any errors

### Screenshots
https://github.com/NixOS/nixpkgs/assets/91027295/5e8cc334-2b2c-45ba-88d4-f853278daa25

### Notify maintainers
@edwtjo @gytis-ivaskevicius @steinybot @AnatolyPopov @tymscar

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246639
