From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: failed to start bluetooth service
Date: Fri, 19 Feb 2021 15:18:24 +0000
Message-ID: <113694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113694
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The bluetooth service fails to start:

```
systemctl status bluetooth 
● bluetooth.service - Bluetooth service
     Loaded: loaded (/nix/store/vjajymkc6rd0ach79rvw4mx80w07q3xq-bluez-5.55/etc/systemd/system/bluetooth.service; enabled; vendor preset: enabled)
    Drop-In: /nix/store/f6dcfbzj6wx7dm2lp1knwi7xlm149hnd-system-units/bluetooth.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Fri 2021-02-19 16:15:12 CET; 12s ago
       Docs: man:bluetoothd(8)
    Process: 5765 ExecStart=/nix/store/vjajymkc6rd0ach79rvw4mx80w07q3xq-bluez-5.55/libexec/bluetooth/bluetoothd -f /etc/bluetooth/main.conf (code=exited, status=1/FAILURE)
   Main PID: 5765 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 19ms

feb 19 16:15:12 pc systemd[1]: Starting Bluetooth service...
feb 19 16:15:12 pc bluetoothd[5765]: Missing argument for -f
feb 19 16:15:12 pc systemd[1]: bluetooth.service: Main process exited, code=exited, status=1/FAILURE
feb 19 16:15:12 pc systemd[1]: bluetooth.service: Failed with result 'exit-code'.
feb 19 16:15:12 pc systemd[1]: Failed to start Bluetooth service.
```

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.17, NixOS, 21.05pre270709.6b1057b452c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(eduardosm): `""`
 - channels(root): `"nixos-21.05pre270709.6b1057b452c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113694
