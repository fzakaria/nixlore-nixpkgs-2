From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop cannot open links in the browser
Date: Wed, 09 Jun 2021 06:21:49 +0000
Message-ID: <124901.c857416154@nixpkgs.nixlore.dev>
In-Reply-To: <124901@nixpkgs.nixlore.dev>
References: <124901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124901#issuecomment-857416154
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would any of you mind confirming if you can replicate the issue with another browser, e.g. by setting Chromium as default browser temporarily.

I did that by doing (the first line removes the `BROWSER` variable, I'm using `fish`)
```fish
set -e BROWSER
xdg-settings set default-web-browser google-chrome.desktop
signal-desktop
```
This did not change anything, though. Links still aren't being opened upon clicking on them.
