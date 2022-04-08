From: "NULLx76" <NULLx76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jesec-libtorrent failing test
Date: Fri, 08 Apr 2022 11:15:58 +0000
Message-ID: <167854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167854
X-GitHub-Login: NULLx76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
jesec-libtorrent tests fail, making the build fail.

### Steps To Reproduce
Steps to reproduce the behavior:
1. build jesec-libtorrent
2. test fails, failing the build

### Expected behavior
I expect it to build succesfully

### Screenshots
![image](https://user-images.githubusercontent.com/1809198/162423769-e3a5262d-ab98-4ca0-83b4-53d3aa9480b9.png)

![image](https://user-images.githubusercontent.com/1809198/162423796-01b95408-e1fa-4167-881b-60b8c988cc54.png)

### Additional context
I'm building the package with the help of morph to deploy on a server, though this shouldn't really have an impact.

### Notify maintainers
@winterqt @AndersonTorres 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.174-2-pve, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220322_d5d4d98`
 - channels(root): `"nixos-20.09.3246.d4189f68fdb"`
 - nixpkgs: `/home/victor/src/nixos-configs/nix-channel/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167854
