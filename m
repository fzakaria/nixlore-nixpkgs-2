From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS Stage 1 failure when booting 22.11.4091.a08e061a4ee-x86_64 isos
Date: Sat, 13 May 2023 00:31:55 +0000
Message-ID: <231559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231559
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The ISO image does not get past stage one for the gnome image or the kde image, with the message "cannot open blockdev ... unable to read id index table". The gnome iso provides an extra two lines about IO errors that the KDE iso does not.
The gnome one shows that it stops at sector 4597130 consistently.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot either iso image off a usb
2. Select normal boot
3. wait

### Expected behavior
Continue to stage 2

### Screenshots
Gnome iso:
![IMG_20230513_012019a](https://github.com/NixOS/nixpkgs/assets/50517631/dc151744-e33d-42c1-9746-28756839bd80)
Kde iso:
![IMG_20230513_012019](https://github.com/NixOS/nixpkgs/assets/50517631/3d734666-1da3-4887-918d-02430e8060ea)

### Additional context
The laptop im testing this on is already running NixOS so it's not the laptop being funky.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231559
