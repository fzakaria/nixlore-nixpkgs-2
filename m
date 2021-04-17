From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Sat, 17 Apr 2021 07:09:55 +0000
Message-ID: <117081.c821780151@nixpkgs.nixlore.dev>
In-Reply-To: <117081@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-821780151
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, there still some error (possibly after the rebase),

- the gnome-shell missing EGL header (`mesa` dependency fixed this)
- metacity missing `xorg.libXdestroy`
- gnome-flashback missing `xorg.libXxf86vm`

And I'm wondering on how to make the animation smoother in Qemu? It seems increasing the `memsize` doesn't help.
