From: "MichaelAkvo" <MichaelAkvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bug: syncthing-tray isn't dependent on syncthing
Date: Tue, 18 Jan 2022 14:40:37 +0000
Message-ID: <155481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155481
X-GitHub-Login: MichaelAkvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`syncthing-tray` does have `syncthing` as a dependency, so just installing `syncthing-tray` leads to an empty tray icon.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Install `syncthing-tray`
2. Open tray item
3. Try to open preferences

### Expected behavior

When I install `syncthing-tray`, I expect it to be usable without having to specify that "yes, I do want syncthing too".

### Screenshots

No preferences are opened and one can't point to an external syncthing even if one wanted to.
![image](https://user-images.githubusercontent.com/91939214/149957900-80e6a90b-ebeb-4ca8-bd79-aee0ecbc2f1b.png)


### Additional context

This is on KDE Plasma5. Haven't tested on Gnome (or whatever they call it now).

### Notify maintainers

@nickhu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.334814.04bd2d1a470"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155481
