From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gnome-control-center` does not launch
Date: Sun, 07 May 2023 10:46:04 +0000
Message-ID: <230493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230493
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#gnome.gnome-control-center`
2. `gnome-control-center`
3. The program doesn't launch and has exit code 1.

### Expected behavior
The control center launches.

### Screenshots
![image](https://user-images.githubusercontent.com/36706276/236672762-10e6a27f-8f7e-49fe-9807-c44b9e85c499.png)

### Additional context
I believe I have the necessary options enabled to facilitate the launch of this program
```nix
    # needed for GNOME services outside of GNOME Desktop
    dbus.packages = [pkgs.gcr];
    udev.packages = with pkgs; [gnome.gnome-settings-daemon];
```
### Notify maintainers
@jtojnar

### Metadata
```console
[mihai@io:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.12-xanmod1, NixOS, 23.05 (Stoat), 23.05.20230505.3e31380`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/0i243yr22p3wsg2d229bicj0c98x29hr-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230493
