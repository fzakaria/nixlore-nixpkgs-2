From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_qgnomeplatform:_0.8.4_=E2=86=92_0.9.1?=
Date: Wed, 09 Aug 2023 00:08:21 +0000
Message-ID: <245166.c1670469464@nixpkgs.nixlore.dev>
In-Reply-To: <245166@nixpkgs.nixlore.dev>
References: <245166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245166#issuecomment-1670469464
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qt.style = "adwaita";` for gsettings backend (non-GNOME) and `qt.style = "none";` for xdg-desktop-portal backend (GNOME) seem to look good on the desktops I've tested ("always light" is probably better than the "messed up" view :upside_down_face:). If we assume nobody is going to play with this env on these desktops this actually can be acceptable to me.
