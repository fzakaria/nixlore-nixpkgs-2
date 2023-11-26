From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: 2.3.1 -> 3.0.2
Date: Sun, 26 Nov 2023 04:53:17 +0000
Message-ID: <258567.c1826532827@nixpkgs.nixlore.dev>
In-Reply-To: <258567@nixpkgs.nixlore.dev>
References: <258567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258567#issuecomment-1826532827
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note t hat I also get
```
ERROR - Failed to set background message: Portal request failed: org.freedesktop.portal.Error.NotAllowed: Only sandboxed applications can set background status (news_flash_gtk::app:2461)
```
when running the old version of Newsflash on KDE Plasma. The message appears each time I toggle the "Keep running; fetch updates in the background" option in settings as well.

It would be nice to get background support working, I'd assume that's a modern replacement for the systray and notification stack? But I feel that would require a decent amount of work.

PS, I assume adding a desktop file to `~/.config/autostart` with `io.gitlab.news_flash.NewsFlash --headless ` is the main way to auto start the app when running with background on?
