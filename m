From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notifications and other popups are treated like "normal" windows on Plasma Wayland
Date: Thu, 06 May 2021 00:41:47 +0000
Message-ID: <118650.c833143463@nixpkgs.nixlore.dev>
In-Reply-To: <118650@nixpkgs.nixlore.dev>
References: <118650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118650#issuecomment-833143463
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr - I found this: https://community.kde.org/Plasma/Notifications#DesktopEntry_in_notifyrc

I haven't looked through the code yet (I'm not at all familiar with the plasma code) but it sure sounds like there is a disconnect between kwin, application and desktop file.

  > However, KNotifications uses the application name for identification rather than the desktop entry, so a DesktopEntry hint must be placed in the respective notifyrc file, so they can be filed under "applications".
