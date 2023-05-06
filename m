From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scrcpy nix pkg on darwin crops the viewport, making scrcpy unusable
Date: Sat, 06 May 2023 18:50:18 +0000
Message-ID: <230378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230378
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
scrcpy installed via nixpkgs shows screen of phone cropped (I would say 50% of clear estate is cropped). As soon as I replaced this version with the one from homebrew, problem is gone. It's scrcpy 2.0 version in both cases.

### Steps To Reproduce
Steps to reproduce the behavior:
`nix run nixpkgs#scrcpy`

### Expected behavior
Full screen of phone should be visible.

### Screenshots
https://user-images.githubusercontent.com/496233/236641488-3dd2ed0b-4eba-40a4-88c3-95cbc70f68de.png

### Notify maintainers

@DeltaEvo @lukeadams @msfjarvis

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.4.0, macOS 13.3.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixpkgs"`
 - channels(gostrolucky): `"darwin, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230378
