From: "phenax" <phenax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error on executing binary file: No such file or directory
Date: Tue, 22 Dec 2020 07:05:25 +0000
Message-ID: <107375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107375
X-GitHub-Login: phenax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am unable to execute binary files directly. It throws a "No such file or directory" error even though the file does exist. I'd like to know if Im missing something.

```
./node_modules/gentype/gentype.exe: No such file or directory
```

**To Reproduce**
Steps to reproduce the behavior with `gentype` npm package (in a preferably empty directory):
1. Install gentype - `npm install gentype`
2. The file exists - `ls -l ./node_modules/gentype/gentype.exe`
3. Execute to get the error - `./node_modules/gentype/gentype.exe`

**Expected behavior**
Expected the binary to execute without issues.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.12, NixOS, 21.03pre257780.e9158eca70a (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"home-manager, nixos-21.03pre257780.e9158eca70a"`
 - channels(imsohexy): `"home-manager, nixos-21.03pre257780.e9158eca70a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107375
