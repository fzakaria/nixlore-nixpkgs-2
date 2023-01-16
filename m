From: "bachrc" <bachrc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Albert graphical interface bugs
Date: Mon, 16 Jan 2023 10:32:26 +0000
Message-ID: <211071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211071
X-GitHub-Login: bachrc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am on Ubuntu 22.10, with a fresh install of Nix and home manager.
Albert installed with Nix has a strange graphical behavior. The dialog box doesn't have transparency, and when I switch the dialog mode in the preferences, the app crashes, and will never launch again. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. With home manager, added the following :
``` 
home.packages = with pkgs; [
    albert
]
```
2. home-manager switch which works well
3. Launch albert from the terminal
4. After having setup the shortcut, when I do it : no transparency and diverses graphical bugs
5. Go in settings and change front-end to "QML Box model"
6. App crashes and won't launch again until I delete `.config/albert`.

### Expected behavior
There should be transparency and I should be able to change the frontend if needed

### Screenshots
![image](https://user-images.githubusercontent.com/5795145/212655047-247d0035-03aa-4533-9a40-01dc1d66f63b.png)

![image](https://user-images.githubusercontent.com/5795145/212655357-6e9c2a2c-ae68-4d92-a684-0997a1c9c283.png)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@ericsagnes 

### Metadata


```console
➜  .config nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-58-generic, Ubuntu, 22.04.1 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(yohann): `"home-manager, nixgl"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211071
