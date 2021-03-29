From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angelfish: init at 1.8.0
Date: Mon, 29 Mar 2021 21:44:17 +0000
Message-ID: <115368.c809734618@nixpkgs.nixlore.dev>
In-Reply-To: <115368@nixpkgs.nixlore.dev>
References: <115368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115368#issuecomment-809734618
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It first looks through all of _hicolor_, for a given name, _then_ falls back to _breeze_ when it cannot find the icon name.

That's due to an additional layer, which is that when a KDE application looks up icons using the `kicontheme` package, it falls back to `breeze` in case the fallback `hicolor` doesn't have an icon. It's fallbacks all the way down. :laughing: 

But, Kirigami applications _aren't_ KDE desktop applications, and I don't know if they use `kicontheme`.
