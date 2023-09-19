From: "FavoritoHJS" <FavoritoHJS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shotcut crashes extremely often when selecting video
Date: Tue, 19 Sep 2023 23:49:54 +0000
Message-ID: <256203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256203
X-GitHub-Login: FavoritoHJS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when selecting individual items from the playlist in shotcut the program often crashes.

on my machine this also happens with kdenlive, probably similar cause. not reported there because i can get someone else to reproduce shotcut but not bothered with kdenlive.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Get Shotcut
2. Place videos on the playlist
3. Select another video

### Expected behavior
The program to not crash.

### Additional context
i wonder if this is related to the ffmpeg 6 update. if so, i'll bet ya most packages importing ffmpeg that have (or one of its dependencies had been) updated recently-ish can (and will!) be broken in a similar manner

### Notify maintainers

@turion @cillianderoiste @woffs @peti 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.6, NixOS, 23.05 (Stoat), 23.05.2422.391e8db1f06`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - channels(hjs): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256203
