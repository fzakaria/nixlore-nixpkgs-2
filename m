From: "JalilArfaoui" <JalilArfaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clipgrab is missing youtube-dl
Date: Wed, 16 Feb 2022 13:59:48 +0000
Message-ID: <160331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160331
X-GitHub-Login: JalilArfaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When started, ClipGrab always want to download youtube-dl. When after that, ClipGrab never finds the video and stays stuck on «please wait while ClipGrab downloads video info» (translated from french).

### Steps To Reproduce
Steps to reproduce the behavior:
1. ... `nix-env -i clipgrab` or configuration.nix
2. ... Start ClipGrab
3. ...

### Expected behavior
youtube-dl dependency should be accessible, and video info should be fetched

### Screenshots

![image](https://user-images.githubusercontent.com/3037833/154279277-d6eacaa4-da0a-4fd1-ae2b-124e8d820abf.png)

![image](https://user-images.githubusercontent.com/3037833/154279235-ce41ff73-c676-45ac-a909-c0627cffd9c5.png)

### Notify maintainers
@r-ryantm 
@LeSuisse 
@prusnak 
@siraben 

### Metadata

```console
~  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.94, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.11, nixos-21.11.335665.0f316e4d72d"`
 - channels(jalil): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160331
