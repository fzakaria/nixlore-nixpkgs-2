From: "spacebanana420" <spacebanana420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Vscodium] GUI display is completely broken
Date: Fri, 06 Oct 2023 18:41:21 +0000
Message-ID: <259431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259431
X-GitHub-Login: spacebanana420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After a certain system update early this week, Vscodium became completely unusable, with most text and icons being invisible as well as some other GUI elements

### Steps To Reproduce
Steps to reproduce the behavior:
1. Switch to NixOS unstable
2. Update your system after installing the ```vscodium``` package
3. Reboot if necessary
4. Launch Vscodium, the GUI should be broken

### Expected behavior
Text, icons, etc were supposed to be displayed propely

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/98528301/215af6c0-ccf8-4193-a37a-5ae997474d06)

### Additional context
This issue also happened with Vencord Desktop, so I assume it's related to electron or a framework/environment that both Vscodium and Vesktop use

### Notify maintainers
@Synthetica9
@turion
@bobby285271

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[space@CirnOS:~]$ nix-shell -p nix-info --run "nix-info -m"
these 6 paths will be fetched (0.75 MiB download, 10.18 MiB unpacked):
  /nix/store/xfjqspcc9442hi0lm0szv3sw75zswvml-file-5.45
  /nix/store/pnndfnlqvbfj0m86q7dxnyk2lw88k6a8-gnu-config-2023-07-31
  /nix/store/2jp6cv2q4cgh91f5lp57p945rq98ldhr-gnumake-4.4.1
  /nix/store/ay0p9mbw1w3zkvwzx3c94xq7x8jrn9wq-patchelf-0.15.0
  /nix/store/3pfjacvdg9f491lfqc9qb2d0nknx73fb-stdenv-linux
  /nix/store/yllcj971mwa0rvgwvd876a52391m8s9y-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/pnndfnlqvbfj0m86q7dxnyk2lw88k6a8-gnu-config-2023-07-31' from 'https://cache.nixos.org'...
copying path '/nix/store/xfjqspcc9442hi0lm0szv3sw75zswvml-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/2jp6cv2q4cgh91f5lp57p945rq98ldhr-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ay0p9mbw1w3zkvwzx3c94xq7x8jrn9wq-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yllcj971mwa0rvgwvd876a52391m8s9y-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/3pfjacvdg9f491lfqc9qb2d0nknx73fb-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11pre532072.81e8f48ebdec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(space): `"nixos"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259431
