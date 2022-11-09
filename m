From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry pi kernel tries to write to read-only memory
Date: Wed, 09 Nov 2022 02:20:10 +0000
Message-ID: <200326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200326
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If I boot on raspberry pi 3B (v 1.2) with the kernel `boot.kernelPackages = pkgs.linuxPackages_rpi3;`, it crashes at startup with an error:
```
Unable to handle kernel write to read-only memory at virtual address ffffffc00a7ae1… 
```
Full error:
![image](https://user-images.githubusercontent.com/2164118/200721186-64f33fe7-31dc-415d-8ecf-8e3eee02b33b.png)

### Steps To Reproduce
Steps to reproduce the behavior:
1. boot en the raspberry pi 3B with `boot.kernelPackages = pkgs.linuxPackages_rpi3;`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200326
