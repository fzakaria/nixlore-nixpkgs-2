From: "DaKingof" <DaKingof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bitwig missing libpipewire-0.3.so.0
Date: Thu, 15 Sep 2022 18:02:07 +0000
Message-ID: <191366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191366
X-GitHub-Login: DaKingof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unstable Bitwig doesn't know where libpipewire-0.3.so.0 is when attempting to load the Pipewire audio device.

Console error
```
[2022-09-15 05:12:33.011 float-document-master info] Starting engine for New 1
[2022-09-15 05:12:33.013 float-gui-widgets info] Connecting audio engine to project New 1
[2022-09-15 05:12:33.203 float-gui-widgets error] Engine failed to open audio device: Could not open audio host API plug-in PipeWire: libpipewire-0.3.so.0: cannot open shared object file: No such file or directory
[2022-09-15 05:12:33.203 float-document-master error] Error launching or running engine for project New 1: Error openning audio device: Could not open audio host API plug-in PipeWire: libpipewire-0.3.so.0: cannot open shared object file: No such file or directory
[2022-09-15 05:12:33.204 float-gui-widgets info] Closing audio IO device ...
[2022-09-15 05:12:33.205 notifications error] Could not open audio device: Could not open audio host API plug-in PipeWire: libpipewire-0.3.so.0: cannot open shared object file: No such file or directory
[2022-09-15 05:12:37.805 float-main-app info] All controllers successfully stopped before application quits
[2022-09-15 05:12:38.107 ramona-server error] Connection broken with client:
        java.net.SocketException: Socket closed
```
![image](https://user-images.githubusercontent.com/31186364/190475087-e3122bee-2323-421d-b2a8-be006ac01501.png)


```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.7-zen2, NixOS, 22.11 (Raccoon), 22.11pre408824.ee55809e316`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(mend): `"nixpkgs, unstable"`
 - nixpkgs: `/home/mend/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191366
