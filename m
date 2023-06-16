From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: feroxbuster does not work, looks for files in /usr/share
Date: Fri, 16 Jun 2023 20:23:01 +0000
Message-ID: <238139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238139
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`feroxbuster` fails with the "Could not open /usr/share/seclists/Discovery/Web-Content/raft-medium-directories.txt" error message.

### Steps To Reproduce

1. Run `feroxbuster -u https://www.bbc.com/`.
2. See the error message.

### Expected behavior

`feroxbuster` working properly.

### Notify maintainers

@fabaff

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 22.11 (Raccoon), 22.11.4501.124e028a0c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238139
