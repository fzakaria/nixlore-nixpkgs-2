From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mangohud not worked
Date: Wed, 18 Aug 2021 17:08:30 +0000
Message-ID: <134679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134679
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Mangohud does not work in Intel + NVIDIA configuration.

### Steps To Reproduce
Steps to reproduce the behavior:
1. environment.systemPackages = with pkgs; [ mangohud ];
2. mangohud {glxgears,vkcube}

### Expected behavior
MANGOHUD: Failed to open 64bit libXNVCtrl.so.0: libXNVCtrl.so.0: cannot open shared object file: No such file or directory
MANGOHUD: XNVCtrl loader failed to load

### Screenshots
![image](https://user-images.githubusercontent.com/86075850/129941532-26035002-b7c1-4956-8258-fc5d70cc5455.png)
![image](https://user-images.githubusercontent.com/86075850/129943224-2751780e-df66-45dc-85b3-7291bfe66cad.png)
![image](https://user-images.githubusercontent.com/86075850/129943496-4ff58956-f8d6-4fc9-a620-3f09731c3aa6.png)

### Additional context
I think this is due to my iron laptop Intel + Nvidia

### Notify maintainers
@ZerataX 

### Metadata
```console
λ ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.10-xanmod1-cacule, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - nixpkgs: `/nix/store/1inzjq0zh5qrl0196qxicl0j83fia916-source`
```

Maintainer information:
```yaml
attribute: mangohud
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134679
