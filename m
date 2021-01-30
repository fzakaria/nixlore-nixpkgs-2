From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cppcheck-htmlreport doesn't work
Date: Sat, 30 Jan 2021 12:02:22 +0000
Message-ID: <111303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111303
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description**
running `cppcheck-htmlreport` which is a python script included with `cppcheck` fails because the `python` it references does not have `pygments` installed.

**To Reproduce**
Steps to reproduce the behavior:
1. `$ nix-shell -p cppcheck`
2. `$ cppcheck-htmlreport`
3. Observe error `Import Error: No module named pygments`

**Expected behavior**
Should run

**Notify maintainers**
@joachifm
@peti

**Metadata**
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.86, NixOS, 20.09.2497.4a75ca4a4e7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2497.4a75ca4a4e7, nixos-unstable-21.03pre261529.d9dba88d08a"`
 - channels(larry): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111303
