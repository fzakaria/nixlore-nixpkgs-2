From: "rongxuanhong" <rongxuanhong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: failed to build bootstrap-stage0-stdenv-linux.drv due to signal 11 (Segmentation fault)
Date: Tue, 07 Dec 2021 13:02:06 +0000
Message-ID: <149358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149358
X-GitHub-Login: rongxuanhong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
failed to build `bootstrap-stage0-stdenv-linux.drv` due to signal 11 (Segmentation fault)。
I confirm this will happen on **arrch64 platform**，but **without problem on x86_64 platform**.

### Steps To Reproduce
1. rebuild the nginx
2. run `nix-build '<nixpkgs>' --check -A nginx`
3. it will start to build package relative to bootstrap before rebuilding the nginx

### Expected behavior
successfully building the  `bootstrap-stage0-stdenv-linux.drv` file and the other boostrap derivation .

### Screenshots
![image](https://user-images.githubusercontent.com/16953442/145028840-9cb6de9e-235b-4b2b-ac01-999cd777b100.png)

### Additional context
relative issue https://github.com/NixOS/nixpkgs/issues/148391
### Metadata
system : aarch64-linux
host os: centos 7.6
version: nix-2.4
sanbox: yes
Maintainer information:
cc @vcunat @Ericson2314 @synthetica

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149358
