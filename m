From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jami daemon as a service
Date: Thu, 31 Mar 2022 08:56:47 +0000
Message-ID: <166542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166542
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Jami daemon as a service**

In addition to various clients, we currently package jami-daemon, although it's not really usable in it's current form. For one, it doesn't output the binary in the `bin` folder as you'd expect, meaning that `jamid` is not correctly brought into scope. Instead the binary resides in `libexec`. Apart from fixing this, though, jami-daemon would be much more usable if it was a service you could enable.

**Metadata**

* homepage URL: https://jami.net/
* source URL: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/networking/instant-messengers/jami/daemon.nix#L133
* license: [](https://spdx.org/licenses)GNU General Public License v3.0 or later
* platforms: unix, linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166542
