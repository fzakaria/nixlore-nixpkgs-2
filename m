From: "hhamelin" <hhamelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cava does not work
Date: Tue, 13 Jun 2023 07:06:44 +0000
Message-ID: <237498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237498
X-GitHub-Login: hhamelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cava does not react to any system audio.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install cava
2. Run it
3. There is no response to any audio

### Expected behavior
Cava working D:

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
- I am on Fedora Silverblue (Kinoite) 38, using Pipewire
- There is some reports that cava may accidentally pick up microphone audio instead of playback (on pipewire), this is not the issue
- I built from source inside a distrobox and it behaved correctly (but only when i specified release 0.8.3, pulling directly from master gave me the same result.

### Notify maintainers

@r-ryantm @jul1u5

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[soko@desktop:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/h78a7vdyqqx6c24ywlwirkblncqf4jqh-nix-info
copying path '/nix/store/h78a7vdyqqx6c24ywlwirkblncqf4jqh-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5-200.fc38.x86_64, Fedora Linux, 38.20230606.0 (Kinoite), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237498
