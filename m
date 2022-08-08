From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VS Code: Retry as Sudo doesn't work since 1.70
Date: Mon, 08 Aug 2022 12:54:04 +0000
Message-ID: <185662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185662
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It seems that since VS Code 1.70, #49643 and #76526 are back.
This time, the error message when clicking "Retry as Sudo..." is 
```
Failed to save 'filename': User did not grant permission.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open VS Code;
2. Try to save a root-owned file;
3. Click "Retry as Sudo...";
4. See error.

### Expected behavior
A prompt appears to ask your password.

### Notify maintainers
@eadwu @Synthetica9 @maxeaubrey @bobby285271

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.16-zen1, NixOS, 22.11 (Raccoon), 22.11.20220807.4bdf416`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185662
