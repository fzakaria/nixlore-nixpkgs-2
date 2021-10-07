From: "halturin" <halturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome files "trash:///" Operation not supported
Date: Thu, 07 Oct 2021 14:40:18 +0000
Message-ID: <140860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140860
X-GitHub-Login: halturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't open my trash folder in Gnome Files. It very looks like https://github.com/NixOS/nixpkgs/issues/2746

### Screenshots
![image](https://user-images.githubusercontent.com/118860/136406952-00629ff8-9af8-46f8-85f9-0e911776f562.png)


```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`                                     
 - host os: `Linux 5.14.9, NixOS, 21.11 (Porcupine)`            
 - multi-user?: `yes`                                           
 - sandbox: `yes`                                               
 - version: `nix-env (Nix) 2.3.15`                              
 - channels(root): `"nixos-21.11pre320706.01f2f2842aa"`         
 - channels(taras): `"home-manager"`                            
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
 ````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140860
