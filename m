From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: use upstream make install
Date: Mon, 17 Oct 2022 15:39:11 +0000
Message-ID: <195744.c1281074176@nixpkgs.nixlore.dev>
In-Reply-To: <195744@nixpkgs.nixlore.dev>
References: <195744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195744#issuecomment-1281074176
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should that substitute be `/etc/X11/xkb/` instead?

Might have something to do with https://chromium.googlesource.com/chromium/src/+/7f847625f24d8152c13ebd1a3d75c264f50633b5/ui/events/ozone/layout/xkb/xkb_keyboard_layout_engine.cc#673 `XKB_CONTEXT_NO_DEFAULT_INCLUDES` getting set.
