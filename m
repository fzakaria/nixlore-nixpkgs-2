From: "clayt0nk" <clayt0nk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package noto-fonts-cjk-sans not installable
Date: Sun, 28 Aug 2022 10:25:11 +0000
Message-ID: <188602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188602
X-GitHub-Login: clayt0nk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
All attempts to install this package error out

### Steps To Reproduce
Steps to reproduce the behavior:

nix-env -iA nixos.noto-fonts-cjk-sans
error: attribute 'noto-fonts-cjk-sans' in selection path
'nixos.noto-fonts-cjk-sans' not found

### Expected behavior
Package should install per the instructions on
https://search.nixos.org/packages?channel=22.05&show=noto-fonts-cjk-sans&from=0&size=50&sort=relevance&type=packages&query=cjk

### Additional context
Trying to install in configuration.txt fails in the same way.

### Notify maintainers
Mathnerd314 <mathnerd314.gph+hs@gmail.com>
Emily <nixpkgs@emily.moe>

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.126, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337973.511f6a5c324"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
same as above
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188602
