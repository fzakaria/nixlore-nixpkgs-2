From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: imhex: File opening does not work
Date: Tue, 01 Aug 2023 08:03:44 +0000
Message-ID: <246512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246512
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The "Open file" feature does not work.

### Steps To Reproduce

Steps to reproduce the behavior:

1. Start `imhex`.
2. Select "File" -> "Open File..." from the main menu.
3. See the error message:

![error](https://github.com/NixOS/nixpkgs/assets/57048005/108a068f-da6d-49a4-bc57-02daddef0e3c)

### Expected behavior

The open file dialog works.

### Notify maintainers

@Luis-Hebendanz 

### Metadata

```console
nix-shell -p nix-info --run "nix-info -m"                                                                                                                                           ✔ 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.39, NixOS, 23.05 (Stoat), 23.05.2385.48e82fe1b1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246512
