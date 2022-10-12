From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbus: should NixOS disable traditional activation?
Date: Wed, 12 Oct 2022 09:37:59 +0000
Message-ID: <195649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195649
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent versions of D-Bus adds the `--disable-traditional-activation` configure flag: https://gitlab.freedesktop.org/dbus/dbus/-/merge_requests/107.

This seems to allow hardening of D-Bus systemd unit.
Should we add this configure option when `enableSystemd` is true?
Does NixOS need traditional D-Bus services?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195649
