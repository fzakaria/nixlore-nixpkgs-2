From: "icyrockcom" <icyrockcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.tophat not working
Date: Wed, 05 Oct 2022 00:37:51 +0000
Message-ID: <194524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194524
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`gnomeExtensions.tophat` installs, but doesn't work. It shows the no-entry-permitted icon and the error message when clicking:
```
Something went wrong while starting TopHat

It looks like your computer is missing GIRepository (gir) bindings for the following libraries: GTop

Error details

Error: Requiring GTop, version none: Typelib file for namespace 'GTop' (any version) not found
```
### Steps To Reproduce
1. Add `pkgs.gnomeExtensions.tophat` to `environment.systemPackages` in `configuration.nix`
2. Log out / log in

### Expected behavior
It should work.

### Screenshots
Error message:

![image](https://user-images.githubusercontent.com/785140/193954914-1157b191-b964-4d36-a610-991696c5ce47.png)

### Additional context
Add any other context about the problem here.

Using flakes for configuration management.

### Notify maintainers

@piegamesde

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.68, NixOS, 22.11 (Raccoon), 22.11.20220926.62228cc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194524
