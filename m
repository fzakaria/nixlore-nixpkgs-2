From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fractional scaling patches should be applied to gnome-control-center
Date: Sun, 12 Sep 2021 16:45:28 +0000
Message-ID: <137549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137549
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently Gnome on Nix doesn't support fractional scaling under X11, which makes life utterly inconvenient.

Just two simple patches can fix that:

- https://salsa.debian.org/gnome-team/gnome-control-center/-/raw/ubuntu/master/debian/patches/ubuntu/display-Support-UI-scaled-logical-monitor-mode.patch
- https://salsa.debian.org/gnome-team/gnome-control-center/-/raw/ubuntu/master/debian/patches/ubuntu/display-Allow-fractional-scaling-to-be-enabled.patch

It would be good to have them at least as an option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137549
