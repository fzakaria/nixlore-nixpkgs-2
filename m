From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ddcutil: Install udev rool to allow group-based monitor brightness setting
Date: Mon, 29 Jun 2020 15:36:24 +0000
Message-ID: <91771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91771
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`ddcutil`](https://www.ddcutil.com/) and its GUI `ddcui` allow adjusting the hardware settings (e.g. brightness) of external monitors.

This works with `root` everywhere, but a better way (on NixOS) is to install the upstream udev rule ([see here](https://github.com/rockowitz/ddcui/issues/20#issuecomment-650829006)) so that users of an `i2c` group can adjust monitor brighness without having to be root.

It would be cool for somebody to try that udev rule, and up in NixOS accordingly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91771
