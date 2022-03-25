From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia udev process fails
Date: Fri, 25 Mar 2022 01:24:11 +0000
Message-ID: <165719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165719
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Mar 24 18:20:17 porty systemd-udevd[90508]: card0: Process '/nix/store/dndi916j6yxzfzzj2sma2llhrlwahq06-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia0 c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 0'' failed with exit code 1.
Mar 24 18:20:17 porty systemd-udevd[90533]: card0-DP-3: Process '/nix/store/dndi916j6yxzfzzj2sma2llhrlwahq06-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia3 c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 3'' failed with exit code 1.
Mar 24 18:20:17 porty systemd-udevd[90584]: card0-DP-2: Process '/nix/store/dndi916j6yxzfzzj2sma2llhrlwahq06-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia2 c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 2'' failed with exit code 1.
Mar 24 18:20:17 porty systemd-udevd[90508]: card0-DP-1: Process '/nix/store/dndi916j6yxzfzzj2sma2llhrlwahq06-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia1 c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 1'' failed with exit code 1.
Mar 24 18:20:17 porty systemd-udevd[90574]: card0-HDMI-A-1: Process '/nix/store/dndi916j6yxzfzzj2sma2llhrlwahq06-bash-5.1-p16/bin/bash -c 'mknod -m 666 /dev/nvidia1 c $(grep nvidia-frontend /proc/devices | cut -d \  -f 1) 1'' failed with exit code 1.
```

This is on latest nixos unstable `commit 1ec61dd4167f04be8d05c45780818826132eea0d (nixos/nixos-unstable)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165719
