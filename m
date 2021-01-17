From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbus-daemon complains about unknown user "pulse" and unknown group "netdev"
Date: Sun, 17 Jan 2021 09:04:02 +0000
Message-ID: <109611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109611
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My syslog journal on `nixos-unstable` contains the following error messages:

~~~~
dbus-daemon[1405]: dbus[1405]: Unknown username "pulse" in message bus configuration file
dbus-daemon[1405]: dbus[1405]: Unknown group "netdev" in message bus configuration file
~~~~

The system appears to be working fine, so clearly this is not a critical problem, but still it's probably not good either. Maybe NixOS should ensure that those entries exist?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109611
