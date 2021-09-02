From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evolution, epiphany: Webkitgtk bubblewrapper crashes when LD_LIBRARY path points into /run/current-system/** (the case on a pipewire system with jack emulation)
Date: Thu, 02 Sep 2021 15:33:26 +0000
Message-ID: <110468.c911813186@nixpkgs.nixlore.dev>
In-Reply-To: <110468@nixpkgs.nixlore.dev>
References: <110468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110468#issuecomment-911813186
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using @Artturin's patch fixed the account login screen not appearing and epiphany instantly crashing.

However, now I have another issue. Starting either epiphany/Gnome account login works fine but the window is blank.

![Captură de ecran de la 2021-09-02 18-32-38](https://user-images.githubusercontent.com/36706276/131873228-7e95a535-9c5e-4ab7-96ad-81bfcee6e0dd.png)

Oddly enough, https://html.duckduckgo.com works

This is a relevant issue I found, but it's from 2 years ago https://gitlab.gnome.org/GNOME/epiphany/-/issues/570

EDIT: prepending `WEBKIT_DISABLE_COMPOSITING_MODE=1` fixed it.
