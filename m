From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Tue, 27 Apr 2021 18:02:41 +0000
Message-ID: <117081.c827803675@nixpkgs.nixlore.dev>
In-Reply-To: <117081@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-827803675
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another minor setback is the configuration over here: [#67389 (comment)](https://github.com/NixOS/nixpkgs/pull/67389#issuecomment-524565602) no longer works. The xdg folders do not get updated when changing it on a live system.

I do not think it ever worked that way. It probably only has effect on login (IIRC some GNOME component is asking user to confirm that and then stores the values to `~/.local/share` overriding the config.)

Just tried in a fresh VM and I am not asked (or maybe it was part of initial-setup which only runs for imperatively created users or something) and the user dirs match what I set in `environment.etc."xdg/user-dirs.defaults".text`.
