From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Tue, 22 Feb 2022 10:40:35 +0000
Message-ID: <160343.c1047659728@nixpkgs.nixlore.dev>
In-Reply-To: <160343@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1047659728
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May I ask will `bluetooth-sendto <file>` still expected to work on non-GNOME DEs?

> `bluetooth-sendto` program (`gnome.gnome-bluetooth`) does not seem to show file chooser when executed any more.

I just did a fresh installation of GNOME OS using latest `gnome_os_installer_367892.iso`, and I also cannot see filechooser / device selection widget there. Looks like the device selection widget is removed in [this commit](https://gitlab.gnome.org/GNOME/gnome-bluetooth/-/commit/239a53d90c8182a95af15b8601223e7feeab89f4) :crying_cat_face:
