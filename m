From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Regression: some CIFS/SMB3 mounts broken on 22.05 / linux-5.18.8+
Date: Sun, 10 Jul 2022 20:40:57 +0000
Message-ID: <181016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181016
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Description in https://lore.kernel.org/linux-cifs/211885e7-1823-9118-836b-169c7163d7c2@gmail.com/T/#u

### Steps To Reproduce
Steps to reproduce the behavior:
1. find a smb server ("`srv`") running samba<4.15
1. `mount.cifs -o vers=3.1.1,... //srv ./mntpnt`

### Expected behavior
Mount works as it did on linux-5.18.7.

### Additional context
* Also observed by others: https://bugs.archlinux.org/task/75241
* From what I can see from the diffstats this hasn't been addressed in 5.18.9 or 5.18.10 so far.

### Notify maintainers

### Metadata

 - host os: `Linux 5.18.9, NixOS, 22.05 (Quokka), 22.05.1543.71d7a4c037d`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181016
