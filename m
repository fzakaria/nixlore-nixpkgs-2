From: "cathaysia" <cathaysia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vscode-extensions.vadimcn.vscode-lldb
Date: Mon, 03 Jul 2023 08:22:20 +0000
Message-ID: <241235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241235
X-GitHub-Login: cathaysia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

> nix-shell -p vscode-extensions.vadimcn.vscode-lldb

### Build log

https://gist.github.com/cathaysia/6b8c165b6d3812fc7dde327486c63c07

### Additional context

this works well for linux x86_64

### Notify maintainers

@nigelgbanks 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241235
