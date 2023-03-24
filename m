From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mullvad GUI no longer works after ce546c7
Date: Fri, 24 Mar 2023 20:59:10 +0000
Message-ID: <222952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222952
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Due to a discrepancy between mullvad and mullvad-vpn package versions, Mullvad VPN GUI refuses to connect and displays an error advising to restart the application. Restarting the application doesn't help, btw.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `mullvad` and `mullvad-vpn` packages
2. `sudo systemctl start mullvad-daemon`
3. Run `mullvad-gui` and attempt to connect

### Expected behavior
Mullvad GUI should allow me to connect to their servers.

### Screenshots
![image](https://user-images.githubusercontent.com/660911/227638045-90d17437-983a-4646-a3ce-e2daa341d49d.png)

### Additional context
Tracking nixos-unstable
UI displays an error: "App is out of sync" "Please quit and restart the app"
mullvad version 2023.2
mullvad-vpn version 2023.1

### Notify maintainers
@Br1ght0ne @ymarkus @ataraxiasjel @cole-h 

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.7, NixOS, 23.05 (Stoat), 23.05pre466479.19cf008bb18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222952
