From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser-bundle-bin: fix (noscript) extension startup
Date: Wed, 04 Nov 2020 08:35:57 +0000
Message-ID: <102622.c721590631@nixpkgs.nixlore.dev>
In-Reply-To: <102622@nixpkgs.nixlore.dev>
References: <102622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102622#issuecomment-721590631
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thank you, NoScript is back for me at least for the initial start up after `rm -fR ~/.local/share/tor-browser`.
> > EDIT: after a restart, NoScript is gone again :(
> 
> By gone, you mean gone from the UI or gone from `about:addons` ?
> (for me its just not visible in the UI, but still there and working after restart)

In my second test just now of your PR, NoScript persisted after a restart and didn't disappear from the UI; in my previous test, JS was enabled in the Safest mode and NoScript was missing from the UI (I didn't check about:addons). Looks like it's the same behavior I had with the 9.x versions where addons disappeared unpredictably on restarts - sometimes they persisted, sometimes not.
