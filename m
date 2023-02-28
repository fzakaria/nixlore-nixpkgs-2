From: "Silverdev2482" <Silverdev2482@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi NixOS Images log annoying info to all ttys.
Date: Tue, 28 Feb 2023 03:16:52 +0000
Message-ID: <218731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218731
X-GitHub-Login: Silverdev2482
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Raspberry Pi NixOS images log stuff to the tty which Is a massive nuisance.

The current Image I am using is,
nixos-sd-image-23.05pre458737.c7132173806-aarch64-linux.img
However I have used different Images in the past and ran into the same problem
I am on a raspberry pi 4, neofetch say it is: Raspberry Pi 4 Model B Rev 1.1

These logs shouldn't be sent to the tty at all or they should be sent to a single tty.
On the tty they are sent to there should be a notice logs will appear here and a basic
tutorial on how to switch tty -  The tutorial is probably not necessary if the logs aren't
on the default tty 

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
[root@nixos:/]#  nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.95, NixOS, 23.05 (Stoat), 23.05pre458737.c7132173806`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos-23.05pre458737.c7132173806"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218731
