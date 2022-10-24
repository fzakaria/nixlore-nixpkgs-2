From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lnav is not building on aarch64-linux
Date: Mon, 24 Oct 2022 08:39:02 +0000
Message-ID: <197512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197512
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to install lnav on a aarch64-linux machine `nix-shell -p lnav`

### Build log

https://hydra.nixos.org/build/194367636/nixlog/2

### Additional context
Add any other context about the problem here.

### Notify maintainers
@dochang @ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`                                                                                                            
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05.20221018.47edaa3`                                                              
 - multi-user?: `yes`                                                                                                                   
 - sandbox: `yes`                                                                                                                       
 - version: `nix-env (Nix) 2.8.1`                                                                                                       
 - channels(root): `"nixos-22.05.2889.67e45078141"`                                                                                     
 - nixpkgs: `/nix/store/c2ashkynf2ihx7mkjwbsjcbd03wl1nd7-source`  
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197512
