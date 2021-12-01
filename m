From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opensnitch-ui doesn't install .desktop file at the right place and can't be found in the desktop environment menu
Date: Wed, 01 Dec 2021 16:52:58 +0000
Message-ID: <148168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148168
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

opensnitch-ui program is not available from GNOME menu certainly because its .desktop is at the wrong place

### Steps To Reproduce

Install opensnitch-ui and look into /nix/store, the file full path is available in `/nix/store/p5hllrz4jr76vqx96cs6sy9a18bxscs3-opensnitch-ui-1.3.6/lib/python3.9/site-packages/usr/share/applications/opensnitch_ui.desktop`

It seems the `lib/python3.9/site-packages` part shouldn't be there.

### Expected behavior

Install opensnitch-ui and be able to find it in desktop environment menu

### Notify maintainers

@raboof 

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.333840.6bfd8c700fe"`
 - channels(solene): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148168
