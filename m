From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibreOffice does not get some fonts including WQY ZenHei
Date: Sat, 18 Jul 2020 09:10:23 +0000
Message-ID: <93396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93396
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Some fonts such as WQY ZenHei cannot be used in LibreOffice after these fonts are installed.

**To Reproduce**
Steps to reproduce the behavior:
1. Install `libreoffice`.
2. install `wqy_zenhei`.
3. Open LibreOffice.
4. Choose "Create: Writer Document" or "Create: Impress Presentation", etc.
5. Navigate to the choice box of fonts.
6. Notice that WQY ZenHei is not inside.

**Expected behavior**
Expected installed fonts such as WQY ZenHei to appear in the font choice box in LibreOffice Writer, LibreOffice Impress, and other pieces of software in LibreOffice suite.

**Screenshots**
![Screenshot_20200718_165917](https://user-images.githubusercontent.com/44064051/87849042-195aca80-c918-11ea-95c8-fece27a0389f.png)

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@7c6f434c

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.132, NixOS, 20.09pre234194.8d05772134f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(shamrock): `"home-manager"`
 - channels(root): `"nixos-20.09pre234194.8d05772134f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: libreoffice
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93396
