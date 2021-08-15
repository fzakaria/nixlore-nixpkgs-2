From: "Jiehong" <Jiehong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qview: opening webp images does not work (but should)
Date: Sun, 15 Aug 2021 13:56:26 +0000
Message-ID: <134210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134210
X-GitHub-Login: Jiehong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
qview support a list of images format, including webp:

https://interversehq.com/qview/formats/

However, if you try opening a webp image in nixos, you get "unsupported image format".

This format is listed as "optional", so it might just be a matter of activating it somehow.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install qview with nex
2. run "qview image.webp"
3. see error message

### Expected behavior
Image should be opened.

### Screenshots
Not needed

### Additional context
Add any other context about the problem here.

### Notify maintainers
@acowley 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.19, NixOS, 21.05.2428.2d6ab6c6b92 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.2478.a445f582988"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134210
