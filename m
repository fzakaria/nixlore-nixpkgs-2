From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nvidia=5Fx11:_510.47.03_=E2=86=92_510.54?=
Date: Mon, 21 Feb 2022 20:04:30 +0000
Message-ID: <160407.c1047192855@nixpkgs.nixlore.dev>
In-Reply-To: <160407@nixpkgs.nixlore.dev>
References: <160407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160407#issuecomment-1047192855
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version bump appears to fix power management (i.e. suspend with hardware.nvidia.powerManagement enabled) on Wayland, at leat for my system. I doubt enabling it by default is a good idea yet, but it might be soon; suspending a Gnome session on Wayland *without* having power management enabled, terminally corrupts the display server state.

@fabianhjr, FYI. I'm unlikely to do anything with that.
