From: "axgfn" <axgfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT6 programs fail when using a custom keyboard layout
Date: Sun, 16 Apr 2023 16:32:34 +0000
Message-ID: <226484.c1510426750@nixpkgs.nixlore.dev>
In-Reply-To: <226484@nixpkgs.nixlore.dev>
References: <226484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226484#issuecomment-1510426750
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue a few days ago as well, and worked around it by remapping my keyboard with kanata instead of xkb. It seems to affect all Qt 6 apps, not just Anki, and only at startup. (So if you change the layout with `setxkbmap us` before starting Anki, then change back to your custom layout after it's running, Anki will use the custom layout correctly.)
