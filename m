From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inkcut does not start CUPS print jobs
Date: Fri, 16 Jul 2021 07:46:58 +0000
Message-ID: <130351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130351
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Inkcut is unable to print to a cups printer.

**To Reproduce**
Steps to reproduce the behavior:
1. Add `services.printing.enable = true;` to your config
2. Navigate to `127.0.0.1:631` and add a printer that points to a local vinyl cutter or printer device via its USB device name, for example `usb://Roland/GX-300?serial=0001`
3. Set the printer driver for this device to `Raw > Raw Print Queue`
4. Open Inkcut, go to `Setup` and make a profile for your printer that points to this new printer
5. Attempt to "Send to device" (Ctrl + P) in Inkcut
6. Observe that nothing happens, no new print job is started

**Expected behavior**
Inkcut would start a print job in cups

**Notify maintainers**
@raboof

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.0, NixOS, 21.11.20210704.20887e4 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"2009-20.09.4393.068984c00e0, nixos-21.11pre301985.23cd13167a1, nixpkgs-21.11pre302045.90cbe95037f"`
 - channels(matthew): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130351
