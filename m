From: "Martchus" <Martchus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthingtray: error loading plasmoid's QML
Date: Wed, 23 Aug 2023 12:19:46 +0000
Message-ID: <199596.c1689862141@nixpkgs.nixlore.dev>
In-Reply-To: <199596@nixpkgs.nixlore.dev>
References: <199596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199596#issuecomment-1689862141
X-GitHub-Login: Martchus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you would obviously need to start a Plasma session to reproduce the issue. (Or just launch `plasmashell` or `plasmoidviewer` in another session. I suppose `plasmashell` will work in any X11 session and `plasmoidviewer` in any X11 or Wayland session.)

Maybe it makes more sense if the users that actually use Plasma would do further debugging on their side, though.

By the way, how do you use Syncthing Tray under GNOME? Last time I've checked whether it works there was no general support for system tray icons at all and issues like https://gitlab.freedesktop.org/xdg/xdg-specs/-/issues/84 suggest that GNOME has no generic system tray icon support at all right now. If there are any workarounds those might be worth documenting under https://github.com/Martchus/syncthingtray#known-bugs-and-workarounds and https://github.com/Martchus/syncthingtray#supported-platforms could be extended with a remark to the workaround section.
