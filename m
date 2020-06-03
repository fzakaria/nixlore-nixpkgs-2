From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?gimp:_"volume_doesn=E2=80=99t_implement_mount"_on_"Open_Locatio?= =?utf-8?q?n"?=
Date: Wed, 03 Jun 2020 19:06:54 +0000
Message-ID: <89428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89428
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Gimp seems to fail opening remote locations

**To Reproduce**
Steps to reproduce the behavior:
1. Open gimp from terminal
2. Select File > Open Location from the menu
3. Paste any http(s) source and select Open
4. Check terminal output:
```
file_open_image: mounting remote volume failed, trying to downloadthe file: volume doesn’t implement mount
```

**Expected behavior**
GIMP should download and open the resource from given location

**Notify maintainers**
@jtojnar maybe?

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.15, NixOS, 20.03.2015.e7752db2fb6 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.03.2015.e7752db2fb6"`
 - channels(gurkan): `"home-manager-20.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89428
