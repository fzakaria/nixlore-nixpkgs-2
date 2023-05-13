From: "7c78" <7c78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre not working
Date: Sat, 13 May 2023 16:05:41 +0000
Message-ID: <231692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231692
X-GitHub-Login: 7c78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Calibre does not work.

### Steps To Reproduce
Run `nix-shell -p calibre --run calibre`.
Error:
```
(process:23645): Gtk-WARNING **: 12:04:15.697: Locale not supported by C library.
	Using the fallback 'C' locale.
...
Could not initialize GLX
/tmp/nix-shell-19984-0/rc: line 3: 23645 Aborted                 (core dumped) calibre
```

### Notify maintainers

@kilianar @AndersonTorres 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.14-300.fc38.x86_64, Fedora Linux, 38 (Xfce), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231692
