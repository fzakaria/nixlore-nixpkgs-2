From: "THERAAB" <THERAAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vmware-horizon-client shows black screen on connect to remote client
Date: Thu, 20 Apr 2023 13:24:41 +0000
Message-ID: <227262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227262
X-GitHub-Login: THERAAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When accessing remote machine with vmware-horizon-client, I am able to get past authentication screens and launch a desktop, but it shows only a black screen. It started happening on nixos-unstable sometime last week, most likely after this commit: https://github.com/NixOS/nixpkgs/commit/f63a12f296b806a1b838d6fd8eef99fa65929649

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch VMWare client
2. Connect to a remote to a desktop
3. Black Screen instead of viewing said desktop

### Expected behavior
Connecting to the desktop

### Screenshots
It's a black screen

### Notify maintainers
@Atemu @buckley310 

### Metadata
Sorry I've already rolled back as I need VMWare for work, but it was most recent nixos-unstable pulled ~15 min ago.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227262
