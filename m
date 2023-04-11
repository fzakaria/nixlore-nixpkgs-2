From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop: Start automatically after system login option not working
Date: Tue, 11 Apr 2023 03:27:21 +0000
Message-ID: <225674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225674
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Setting the option in `Settings -> Preferences -> Start automatically after system login` does not work as described.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install pkgs.element-desktop
2. Set the option `Settings -> Preferences -> Start automatically after system login` to true.
3. Reboot the system

### Expected behavior
Element should automatically start on login.

### Screenshots
![image](https://user-images.githubusercontent.com/85082674/231048073-fa77c701-130b-414b-a293-c6fcadf5b429.png)



### Notify maintainers
@Ma27 
@fadenb 
@mguentner 
@Ekleog 
@Ralith 
@dali99 
@sumnerevans 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.10, NixOS, 22.11 (Raccoon), 22.11.2483.49efda9011e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixpkgs, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225674
