From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Sat, 19 Mar 2022 16:17:15 +0000
Message-ID: <155044.c1073037616@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-1073037616
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of clarifications:
* Enabling `xwayland ` explicitly I do see it building and see the config flag specifying the font path to the value of  `programs.xwayland.defaultFontPath`.
* After a more careful check I do see the urw fonts in `/run/current-system/sw/share/X11/fonts`.

Still, the X server doesn't seem aware of the fonts (`xset -q` only shows "built-ins") and `xfig` doesn't work correctly.
