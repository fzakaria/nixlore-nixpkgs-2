From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma on wayland: legacy X11 apps fail to autostart due to missing X11 server but start flawlessly after plasma gets initialized
Date: Thu, 13 Apr 2023 01:13:32 +0000
Message-ID: <225605.c1506174686@nixpkgs.nixlore.dev>
In-Reply-To: <225605@nixpkgs.nixlore.dev>
References: <225605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225605#issuecomment-1506174686
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this is similar to the issues I've had with applications that use a tray icon not working if they're autostarted, as the system tray doesn't exist yet. The Qt [docs](https://doc.qt.io/qt-6/qsystemtrayicon.html#isSystemTrayAvailable) suggest that that shouldn't be an issue, but no idea.
