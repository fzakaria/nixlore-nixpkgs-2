From: "halturin" <halturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vmware segmentation fault
Date: Tue, 31 May 2022 07:22:09 +0000
Message-ID: <175570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175570
X-GitHub-Login: halturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I got a segmentation fault on starting vmware

`home/taras/.nix-profile/bin/vmware: line 54: 1353190 Segmentation fault      (core dumped) "$BINDIR"/vmware-modconfig --appname="VMware Workstation" --icon="vmwre-workstation" `                                                                                                                                                


### Steps To Reproduce
Steps to reproduce the behavior:
1. Install vmware-workstation
2. try to start 
3. 

### Expected behavior
running vmware workstation

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`                                                   
 - host os: `Linux 5.17.7, NixOS, 22.05 (Quokka), 22.05pre378655.48037fd9042` 
 - multi-user?: `yes`                                                         
 - sandbox: `yes`                                                             
 - version: `nix-env (Nix) 2.8.1`                                             
 - channels(root): `"nixos"`                                                  
 - channels(taras): `"home-manager"`                                          
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`              

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175570
