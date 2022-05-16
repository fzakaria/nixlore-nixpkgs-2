From: "sofia-m-a" <sofia-m-a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure for textadept
Date: Mon, 16 May 2022 01:48:08 +0000
Message-ID: <173217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173217
X-GitHub-Login: sofia-m-a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *textadept* (10.8)

### Build log
https://gist.github.com/sofia-m-a/a6ad55304b6a0af183ff0507e4efccc0

### Additional context
The error is in building Scintilla

### Notify maintainers

@raskin @mirrexagon

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/j2r2nlxhwhaiv1ncxz5ip9jhyhmcxc5c-nix-info
copying path '/nix/store/j2r2nlxhwhaiv1ncxz5ip9jhyhmcxc5c-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.14, NixOS, 22.05 (Quokka), 22.05pre360796.73ad5f9e147`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - channels(pree): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173217
