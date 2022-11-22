From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-keyring-daemon uses 100% CPU
Date: Tue, 22 Nov 2022 07:26:52 +0000
Message-ID: <202313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202313
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

As [mentioned](https://gitlab.gnome.org/GNOME/gnome-keyring/-/issues/123) in the gnome-keyring-daemon bug tracker, it uses 100% CPU

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior

It should idle, instead of running that poll/read sequence taking 100% CPU

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.75-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20221120.690ffff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/store/0p5dnqxcz5zwkn24mjaysddx6j3q269i-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202313
