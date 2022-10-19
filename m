From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fluffychat failed to build
Date: Wed, 19 Oct 2022 19:42:46 +0000
Message-ID: <196803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196803
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems related to #186839

### Build log
```
error: hash mismatch in fixed-output derivation '/nix/store/ckplimhxc0wji2xly4b9wdinvgfj1cid-fluffychat-1.2.0-deps-flutter-v2.10.5-x86_64-linux.tar.gz.drv':
         specified: sha256-1PDX023WXRmRe/b1L+6Du91BvGwYNp3YATqYSQdPrRY=
            got:    sha256-xpc4NkK8W1Xojtdv81kqr8MJFXRNj8N1w+PU2ReZYhk=

```

### Notify maintainers
@mkg20001

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.0, NixOS, 22.11 (Raccoon), 22.11.20221012.f634d42`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/store/4lbmf3pbrsb0a5l4713mal64w8hp6na9-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196803
