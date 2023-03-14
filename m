From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qFlipper can't connect to the device
Date: Tue, 14 Mar 2023 09:55:34 +0000
Message-ID: <221144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221144
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
qFlipper timeouts when connection to the device on nixos-unstable.
GUI logs:
```
[APP] qFlipper version 1.2.2 commit nix-1.2.2 5138-11-16T12:46:39
[APP] OS info: NixOS 23.05 (Stoat) 23.05 6.2.5 Qt 5.15.8
[RPC] Starting RPC session...
[RPC] RPC session started successfully.
[RPC] (1) System Protobuf Version START
[RPC] (1) System Protobuf Version ERROR: Operation timeout (generic)
```
Terminal logs:
```
15128 [REG] Detected new device: ...
15145 [DBG] Trying serial port flip_Ryol at /dev/ttyACM0
15145 [DBG] Using  serial port flip_Ryol at /dev/ttyACM0
15145 [RPC] Starting RPC session...
15263 [RPC] RPC session started successfully.
15264 [RPC] (1) System Protobuf Version START
44827 [REG] Device initialization failed: Failed to get protobuf version: Operation timeout (generic)
44834 [RPC] (1) System Protobuf Version ERROR: Operation timeout (generic)
```

### Steps To Reproduce
Steps to reproduce the behavior:
Try to connect to the flipper device via usb.

### Expected behavior
It connects.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@cab404 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.5, NixOS, 23.05 (Stoat)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221144
