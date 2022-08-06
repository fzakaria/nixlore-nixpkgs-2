From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Question] enable additional/optional udisks modules
Date: Sat, 06 Aug 2022 13:53:04 +0000
Message-ID: <185414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185414
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

udisks provides optional modules that allow additional filesystem specific functionality, such as [managing btrfs snapshots](http://storaged.org/doc/udisks2-api/latest/gdbus-org.freedesktop.UDisks2.Filesystem.BTRFS.html#gdbus-method-org-freedesktop-UDisks2-Filesystem-BTRFS.CreateSubvolume).

Those modules need to be enabled [at build-time in via configure flags](https://github.com/storaged-project/udisks#autotools), which [currently is not the case](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/udisks/2-default.nix#L65-L72).

I'd wanted to try out the btrfs module for a personal toy project, but found out they were not enabled. I'm not sure if that is intended, i. e. if there are good reasons to leave the modules disabled, or if simply nobody cared so far.

### Steps To Reproduce
*not applicable*

### Expected behavior
*not applicable*

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@JohnAZoidberg @jtojnar

### Metadata
*not relevant*

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185414
