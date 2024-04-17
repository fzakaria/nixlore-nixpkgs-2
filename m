From: "guoard" <guoard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Telegram desktop does not leave an appindicator in GNOME's top bar
Date: Wed, 17 Apr 2024 18:25:30 +0000
Message-ID: <235512.c2061942652@nixpkgs.nixlore.dev>
In-Reply-To: <235512@nixpkgs.nixlore.dev>
References: <235512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235512#issuecomment-2061942652
X-GitHub-Login: guoard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encounter the same issue due to the lack of a tray icon. Without it, there's no straightforward method to close Telegram, so it remains running in the background, continuously sending notifications.

I'm experiencing a similar issue with other programs, such as `uget`, where tray icons aren't being displayed.

I've encountered several other issues with GNOME on NixOS:

1. Initially, there were no minimize and maximize icons on the titlebar buttons. To address this, I installed `gnome-tweaks` and manually enabled those icons.

2. When I open multiple tabs of the same program, I can't switch between them using ALT + TAB. Instead, I have to use the super key and select the desired window with a mouse click.

3. I haven't found a way to customize the windows bar at the bottom. In Ubuntu, there was an option for this, but I'm unsure if it's relevant to GNOME or not.

4. Telegram media viewer doesn't work either, sound is playing but picture is not visible

If this isn't the appropriate platform for sharing my experience and seeking help with this issues, I apologize. Could you please direct me to the right place for assistance?
