From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `geogebra`: 3D view does not work
Date: Thu, 23 Feb 2023 14:59:13 +0000
Message-ID: <217855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217855
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
3D view in the GeoGebra (5, not 6) package does not work. I am using Wayland on KDE.

### Steps To Reproduce
Steps to reproduce the behavior:
1. start Geogebra
2. go to "View > 3D view"

### Expected behavior

3D view works

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Looks like jogl fails at 

```
javax.media.opengl.GLException: No default device available
```


### Notify maintainers

@sikmir @imsofi 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0, NixOS, 23.05 (Stoat), 23.05.20230222.9e0eed6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - channels(beef): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217855
