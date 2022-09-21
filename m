From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cinnamon: can't turn off screen.
Date: Wed, 21 Sep 2022 11:50:10 +0000
Message-ID: <192235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192235
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I set turn off the screen when incative fot 5 minutes.
When I am not active, after 5 minutes, the screen will close once and then open instantly(per 5 minutes close screen once).
Use xset can reproduce.
### Steps To Reproduce
Steps to reproduce the behavior:
```console
xset dpms force off
```
### Expected behavior
Screen will close once and then open instantly.

### Notify maintainers

@bobby285271
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.68, NixOS, 22.11 (Raccoon), 22.11.20220921.7537ce3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192235
