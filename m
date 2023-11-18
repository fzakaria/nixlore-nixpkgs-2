From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Sat, 18 Nov 2023 13:45:53 +0000
Message-ID: <247766.c1817513948@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1817513948
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1816979523 Looking at `man $(nix-build -A xdg-desktop-portal)/share/man/man5/`, the `sysconfdir` was pointing to `$out/etc` so our configs would not actually be used. 

The NixOS module actually currently relies on having `/etc/xdg` in `XDG_CONFIG_DIRS`, is it preferred for the module to use sysconfdir instead?
