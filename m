From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Logseq full-text search not working
Date: Fri, 05 May 2023 21:47:29 +0000
Message-ID: <230212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230212
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Search seems to work for page titles but not page text.

### Steps To Reproduce
Steps to reproduce the behavior:
1. CTRL+K, look for text that's in a page

### Expected behavior

Returns results for pages that have the given text.

### Notify maintainers

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.0, NixOS, 23.05 (Stoat), 23.05pre478981.08e4dc3a907`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230212
