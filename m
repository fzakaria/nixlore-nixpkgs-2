From: "ign0tus" <ign0tus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A combination of WakeOnLan policies cannot be set
Date: Tue, 26 Sep 2023 21:57:50 +0000
Message-ID: <257509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257509
X-GitHub-Login: ign0tus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [validation function of the WakeOnLan values](https://github.com/NixOS/nixpkgs/blob/d76e8633bfe92a60e59aa1b4074c65f0bee436a9/nixos/modules/system/boot/networkd.nix#L86) of systemd.link units only allows a single value, but the systemd.link specification states that:

> [...] Takes the special value "off" which disables Wake-on-LAN, or space separated list of the following words: phy, unicast, multicast, broadcast, arp, magic, secureon. [^1]

[^1]: https://www.freedesktop.org/software/systemd/man/systemd.link.html#WakeOnLan=

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257509
