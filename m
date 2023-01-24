From: "thyol" <thyol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flexoptix-app build error 404
Date: Tue, 24 Jan 2023 11:43:01 +0000
Message-ID: <212416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212416
X-GitHub-Login: thyol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p flexoptix-app

### Build log
```
building '/nix/store/zcjhh13xzdn7s5jgghnin6j3lij1vcwx-flexoptix-app-5.13.1.AppImage.drv'...

trying https://flexbox.reconfigure.me/download/electron/linux/x64/FLEXOPTIX%20App.5.13.1.AppImage
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://www.flexoptix.net/static/frontend/Flexoptix/default/en_US/files/99-tprogrammer.rules
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/nrj5bvmib14wvg6asg62s7h9n1zc508s-SDL2_mixer-2.0.4' from 'https://cache.nixos.org'...
  0   196    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download flexoptix-app-5.13.1.AppImage from any mirror
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@dasJ

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.89, NixOS, 22.11 (Raccoon), 22.11.1876.339fc3dcc98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - channels(aron): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212416
