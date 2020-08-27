From: "maxxk" <maxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_netsurf:_3.9_=E2=86=92_3.10?=
Date: Thu, 27 Aug 2020 17:59:42 +0000
Message-ID: <96177.c682103302@nixpkgs.nixlore.dev>
In-Reply-To: <96177@nixpkgs.nixlore.dev>
References: <96177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96177#issuecomment-682103302
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! With your input I was able to fix GTK2 version by replacing "#ifdef" with unconditional NSGTK_USE_ICON_NAME here:

https://source.netsurf-browser.org/netsurf.git/tree/frontends/gtk/compat.h?id=11aa682154af6e0d4c7920bb2983df5a6ded126f#n31

For now I will probably test GTK3 version, just in case, and add a patch to this PR.
