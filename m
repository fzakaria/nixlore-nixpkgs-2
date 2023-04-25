From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-wifi-hotspot: desktop file points to unexistent location
Date: Tue, 25 Apr 2023 10:14:56 +0000
Message-ID: <228119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228119
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
[:~] % cat /nix/store/0s4i7zkwls6klbzif4pr6v8a5kn2dqmx-linux-wifi-hotspot-4.4.0/share/applications/wihotspot.desktop 
[Desktop Entry]
Type=Application
Name=Wifi Hotspot
Comment=feature-rich wifi hotspot creator
Comment[de]=Funktionsreicher WLAN-Hotspot-Ersteller
Icon=wihotspot
Exec=sh -c 'env DISPLAY=$DISPLAY XAUTHORITY=$XAUTHORITY /usr/bin/wihotspot'
Terminal=false
Categories=System
Keywords=Hotspot;WiFi
StartupWMClass=wihotspot-gui
[:~] % ls /usr/bin/wihotspot                                             
ls: cannot access '/usr/bin/wihotspot': No such file or directory
```

### Notify maintainers

@onny 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.24, NixOS, 23.05 (Stoat), 23.05pre476638.e78d25df6f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(aroun): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228119
