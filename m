From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.mwprocapture: 1.3.0.4236 -> 1.3.0.4328
Date: Tue, 14 Mar 2023 20:06:48 +0000
Message-ID: <221209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221209
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version V1.3.0.4236 of mwprocapture (the Linux driver for the Magewell Pro Capture family) FTBFS when building against Linux 6.1 or newer.
    
This patch bumps the driver version to 1.3.0.4328 that Magewell published to address this issue. The 1.3.0.4328 release notes state:
    
> Fix problem: driver installation may fail on an operating system with kernel version 6.1 or 6.2.
    
pci.patch has also been dropped as that fix is now applied upstream. Tested using a Magewell Pro Capture Dual HDMI (11080). This fixes #221187

```
total: 2
device path     firmware ver    hardware ver    driver ver      alsa name       device name                   
/dev/video2     1.31            B               1.3.4328        hw:4,0          00:00 Pro Capture Dual HDMI   
/dev/video3     1.31            B               1.3.4328        hw:5,0          00:01 Pro Capture Dual HDMI
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221209
base-commit: 97be145839cbce6efd82476bd15d5406f90f4eef
