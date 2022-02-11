From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord renders a black window on Wayland
Date: Fri, 11 Feb 2022 15:27:32 +0000
Message-ID: <159267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159267
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If you start the standalone (Electron-based) Discord client on Wayland, though possibly only Wayland-on-Nvidia, it renders an entirely black window.

This is not nixos-specific. Various workarounds are posted around the internet; the ones that work best are to run it with --disable-gpu, or (preferrably) --use-gl=desktop. I don't know what implications would come of making the second one the default.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix run nixpkgs#discord

### Expected behavior
The discord window should render. ;-)

### Screenshots

![image](https://user-images.githubusercontent.com/45811/153619025-b5b895da-2f8d-4280-bee0-b2155702cd77.png)
![image](https://user-images.githubusercontent.com/45811/153619068-e9b134a6-f1c1-4ffa-a6b8-5ba777287937.png)

### Notify maintainers

@ldesgoui @MP2E @devins2518

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.16-lqx2, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.6.0`
 - channels(svein): `""`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159267
