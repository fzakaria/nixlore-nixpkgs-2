From: "nesnera" <nesnera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: broadcom_sta fails to build on kernel 6.1.8
Date: Mon, 30 Jan 2023 10:39:01 +0000
Message-ID: <213547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213547
X-GitHub-Login: nesnera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `$ nix-shell -p linuxKernel.packages.linux_6_1.broadcom_sta` ([package](https://search.nixos.org/packages?channel=22.11&show=linuxKernel.packages.linux_6_1.broadcom_sta&from=0&size=50&sort=relevance&type=packages&query=linux_6_1.broadcom_sta))

### Build log
[log](https://gist.github.com/nesnera/eabc32e06691888a845ddd149e37099f)

### Notify maintainers
@X9VoiD 

### Metadata
```$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.8, NixOS, 22.11 (Raccoon), 22.11.2028.def9e420d27`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213547
