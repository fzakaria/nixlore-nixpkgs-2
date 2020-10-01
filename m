From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.xserver.wacom.enable is broken
Date: Thu, 01 Oct 2020 11:21:04 +0000
Message-ID: <99258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99258
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

In 20.09, setting
```
services.xserver.wacom.enable = true;
```

gives:

```
error: --- UndefinedVarError ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
at: (314:62) in file: /nix/store/j769v7iyzkkjgrc1gfqdvqb2qcyzpx4q-source/nixos/modules/services/x11/desktop-managers/plasma5.nix

   313|         ++ lib.optionals config.services.samba.enable [ kdenetwork-filesharing pkgs.samba ]
   314|         ++ lib.optional config.services.xserver.wacom.enable wacomtablet;
      |                                                              ^
   315| 

undefined variable 'wacomtablet'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99258
