From: "Ten0" <Ten0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rxvt-unicode 9.31 gives prompt in the middle of the screen
Date: Wed, 05 Jul 2023 09:35:57 +0000
Message-ID: <241646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241646
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Same thing as https://bugs.archlinux.org/task/77062: prompt is in the middle of the screen.
This doesn't happen on urxvt 9.30.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/9094255/a1da4643-9af5-47c4-8bff-d7bd7a161b86)

### Steps To Reproduce
Probably i3 + urxvt

### Expected behavior
Prompt at top of the screen.

### Additional context
Apparently this is a known bug on the Arch side, and the linked issue gives a patch that fixes it.
https://bugs.archlinux.org/task/77062

### Notify maintainers

@rnhmjoj

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.28, NixOS, 23.11 (Tapir), 23.11.20230701.645ff62`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/12b8sml63980nacpjvh0rlf0w5fg7g8l-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241646
