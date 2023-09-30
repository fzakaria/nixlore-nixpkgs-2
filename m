From: "Vivien-lelouette" <Vivien-lelouette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Monado: Using Monado and SteamVR
Date: Sat, 30 Sep 2023 13:54:15 +0000
Message-ID: <258196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258196
X-GitHub-Login: Vivien-lelouette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, I am not sure if this issue is the right way to ask about my issue.
Feel free to point me in the right direction for me to ask this, and close the issue if it does not meet your issue workflow.

## Problem

After installing the Monado nix package, I do have the Monado softwares and drivers to use VR HMD, but I can't easily register the Monado driver onto SteamVR.

Taking a look at the Monado documentation, you can register the Monado drivers using a script that Steam offers (more information here: https://monado.freedesktop.org/steamvr.html).

Of course this script does not work under Nix OS, and I found no instructions on how to achieve this link in the Nix Monado package.

## Proposal

I understand this could be a weird subject for the Monado package to address, but as using a VR HMD in SteamVR is probably the most important usage for Monado, I think that at least a written documentation would go a long way to ease the use of Monado under Nix. 
However I am unsure on where to put this documentation. A comment in the Monado package may be enough.

## Checklist

- [ x ] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [ x ] checked [open documentation issues] for possible duplicates
- [ x ] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258196
