From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: epiphany: cant play videos
Date: Tue, 14 Mar 2023 01:52:57 +0000
Message-ID: <221102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221102
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I tried to test it because I want see if hw media acceleration actually works now, but I've found out that it doesn't reproduce a single video at all!

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install epiphany
2. Open it (called Web)
3. Try to watch a video on youtube

### Expected behavior
Video plays.

### Additional context
I set the environment variable to have full gstreamer support on all apps that support it, and thought that could be interfering, but even disabling it, video still can't be played.

### Notify maintainers
@jtojnar @bobby285271 @maxeaubrey 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.2-zen2, NixOS, 23.05 (Stoat), 23.05pre461993.0c4800d579a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(l911p): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221102
