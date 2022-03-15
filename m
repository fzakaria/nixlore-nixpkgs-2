From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FIlezilla cannot be installed on NixOS with `nix-env -iA`
Date: Tue, 15 Mar 2022 10:36:35 +0000
Message-ID: <164246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164246
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installing Filezilla from unstable (Version 3.57.0) or 21.11 (Version 3.55.1) it aborts with the following error:

```
error: file 'REPEAT' was not found in the Nix search path (add it using $NIX_PATH or -I)
```

I can install it without a problem as a user package with home-manager, but not as a system package.

### Steps To Reproduce
Steps to reproduce the behavior:

`nix-env -iA nixos.filezilla`
or
`nix-env -iA unstable.filezilla`

### Expected behavior
Install Filezilla as system package.

### Notify maintainers

Pinging @pSub, as the package's maintainer 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.12, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(mathym): `"unstable"`
 - nixpkgs: `/nix/store/0zkxkjl7jzbkfwdxpw3rilwf831w5qpq-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164246
