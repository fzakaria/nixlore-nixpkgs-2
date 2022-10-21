From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkscape: manage extensions -> ValueError: Namespace Gtk not available
Date: Fri, 21 Oct 2022 09:13:25 +0000
Message-ID: <197044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197044
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

inkscape menu -> extensions -> manage extensions

```
ValueError: Namespace Gtk not available
```

on a KDE plasma desktop

im trying to install the inkscape extension [apply transforms](https://github.com/Klowner/inkscape-applytransforms)

### similar issues

https://github.com/NixOS/nixpkgs/pull/161423#issuecomment-1050389549 - ValueError: Namespace Gtk not available

#185911 - missing dependency for inkscape

### Notify maintainers

@jtojnar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.70, NixOS, 22.11 (Raccoon), 22.11.20220928.c45e994`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(user): `""`
 - channels(root): `"nixpkgs-unstable-e9545762b032559c27d8ec9141ed63ceca1aa1ac"`
 - nixpkgs: `/nix/store/nbxm17anvxq4qfaly40hjpy9cfihizlf-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197044
