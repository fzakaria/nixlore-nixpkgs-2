From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop (telegram desktop): calls don't work on latest unstable (crash)
Date: Wed, 09 Jun 2021 10:54:55 +0000
Message-ID: <126285.c857596007@nixpkgs.nixlore.dev>
In-Reply-To: <126285@nixpkgs.nixlore.dev>
References: <126285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126285#issuecomment-857596007
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another idea which I'm currently working on is libtgvoip upgrade, as it seems that it wasn't updated since forever (1 year)

I completely forgot about that package (but I'm not maintaining it so that makes sense :D), sounds like it's time to add an update script for Telegram-Desktop to keep the dependencies in sync.

Looking at `git submodule status` Telegram-Desktop 2.7.5 currently depends on https://github.com/telegramdesktop/libtgvoip/commit/13a5fcb16b04472d808ce122abd695dbf5d206cd so maybe that version will work?
