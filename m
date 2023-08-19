From: "saikatdas0790" <saikatdas0790@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bottles: Doesn't complete setup when installed
Date: Sat, 19 Aug 2023 10:04:42 +0000
Message-ID: <250159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250159
X-GitHub-Login: saikatdas0790
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When the Bottles package starts for the first time, it's supposed to perform some post startup installation for the first time. It gets stuck on this step and keeps coming back to this screen.
![image](https://github.com/NixOS/nixpkgs/assets/7412443/4cb986f8-fd1e-4005-8d1d-03567c7835de)
Essentially clicking on Continue just brings it back to this same screen.


### Steps To Reproduce
Steps to reproduce the behavior:
1. Open bottles for the first time
2. Click on "Continue"
3. Wait for some time for it to finish processing and come back to the same screen

### Expected behavior
Bottles should start letting the user lands on the bottles page

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/7412443/4cb986f8-fd1e-4005-8d1d-03567c7835de)

### Additional context
Additionally, starting Bottles from the terminal gives us logs of the issue and it shows us this:
![image](https://github.com/NixOS/nixpkgs/assets/7412443/f450709d-0e35-499a-88db-829ef7fc1f75)


### Notify maintainers

@khaneliman @SuperSamus @psydvl @SCOTT-HAMILTON 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[saikat@pc-nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.11 (Tapir), 23.11pre514857.caac0eb6bdca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250159
