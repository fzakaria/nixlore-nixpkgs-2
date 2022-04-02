From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-control-center graphical output stops (GNOME 42)
Date: Sat, 02 Apr 2022 23:13:51 +0000
Message-ID: <166980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166980
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

With GNOME 42 on master some tabs cause the application to stop outputting graphically.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open gnome-control-center
2. Click "Applications"

### Expected behavior
See the applications tab

### Screenshots
Here's a screencast of it:
https://matrix-client.matrix.org/_matrix/media/r0/download/matrix.org/umSsjUbDqNBDdfAbbFDQKwPo

### Additional context
When I reopen the gnome-control-center it shows the Applications tab and it works.

### Notify maintainers
@jtojnar 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[ryantm@home2:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.1, NixOS, 22.05 (Quokka), 22.05.20220401.e194871`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220322_d5d4d98`
 - channels(root): `"agenix, nixos-20.09.4407.1c1f5649bb9"`
 - channels(ryantm): `"master"`
 - nixpkgs: `/nix/store/ph7i8qnxh9djkj9wmrhjmscixhn5bwzh-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166980
