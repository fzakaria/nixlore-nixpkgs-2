From: "glwbr" <glwbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_'=C3=A7'_character_does_not_work_anymore_on_"US,_intl.,_wit?= =?utf-8?q?h_dead_keys"_keyboard_layout?=
Date: Fri, 14 Feb 2025 17:51:38 +0000
Message-ID: <239415.c2659936729@nixpkgs.nixlore.dev>
In-Reply-To: <239415@nixpkgs.nixlore.dev>
References: <239415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239415#issuecomment-2659936729
X-GitHub-Login: glwbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey Vitor, setting GTK_IM_MODULE = "cedilla" and QT_IM_MODULE = "cedilla" on my environment variables (environment.variables option on nixos) seemed to fix it on wayland for all apps except the ones chromium based (including Vivaldi where I am typing this now). It appears to be a chromium specific problem, as per this post on [Arch Forums](https://bbs.archlinux.org/viewtopic.php?pid=2211593#p2211593). It seems that chromium+wayland - unlike on X11 - doesn't open _any_ gtk immodule. So there's that.

Setting the `environment vars` fixed for the mentioned apps but in terminal/terminal apps I still get `ć`
