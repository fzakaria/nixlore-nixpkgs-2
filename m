From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xorg.xorgserver:_1.20.14_=E2=86=92_21.1.7?=
Date: Mon, 19 Dec 2022 20:34:22 +0000
Message-ID: <206805.c1358280681@nixpkgs.nixlore.dev>
In-Reply-To: <206805@nixpkgs.nixlore.dev>
References: <206805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206805#issuecomment-1358280681
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #170856 doesn't sound resolved. The upstream bug remained without comments.

I am concerned with the lack of activity regarding that specific issue ticket/entry; it seems like either the circumstances were very specific (a very specific combination of configs, versions of other libraries, etc) or misconfiguration of screen indexes. (See the example to the associated proposed fix/patch: https://gitlab.freedesktop.org/xorg/xserver/-/merge_requests/869#note_1283960 )

```
Section "ServerLayout"
    Identifier     "Layout0"
    Screen      0  "Screen0"
    Screen      2  "Screen1" RightOf "Screen0"
EndSection
```

I think it is likely that a workaround for most users could be adjusting the screen indexes regardless and some more recent issues have emerged due staying on 1.20.z series: https://github.com/NixOS/nixpkgs/issues/206663
