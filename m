From: "roworu" <roworu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: globalprotect-openconnect package installs wrong version
Date: Fri, 03 Dec 2021 03:22:48 +0000
Message-ID: <148378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148378
X-GitHub-Login: roworu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
globalprotect-openconnect has latest version 1.3.4 on https://search.nixos.org/packages?channel=21.11&from=0&size=50&sort=relevance&type=packages&query=globalprotect-openconnect
but when I try to install it I got version 1.2.5

### Steps To Reproduce
Steps to reproduce the behavior:
nix-env -iA nixos.globalprotect-openconnect

### Expected behavior
Install latest version 

### Screenshots
![image](https://user-images.githubusercontent.com/36964755/144539649-d12851ce-014e-4922-a4fa-20b4c6f570b3.png)


### Notify maintainers
@jerith666 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[roworu@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.333896.a640d8394f3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

That my first time reporting issues, so please tell me if any additional info need to be provided.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148378
