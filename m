From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fixes xcb error from qt, had to reenable WrapQtApps
Date: Wed, 16 Nov 2022 01:26:25 +0000
Message-ID: <200782.c1316141119@nixpkgs.nixlore.dev>
In-Reply-To: <200782@nixpkgs.nixlore.dev>
References: <200782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200782#issuecomment-1316141119
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tray applet is still broken on my system at least, and I cannot trace down why... @evanjs @SuperSandro2000 . I tried looking at the AUR pkgbuild and it looks like we have everything. For whatever reason there is no icon on my end and it appears to be a 1x1 pixel section that is clickable. I can post my system build files if one of you could try it out and help me out? I just merged it over to a flake so hopefully that can help?

I wonder if there is a dependency or file pulled in by plasma that is the reason it works, but not for the case of a window manager only environment.
