From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemsettings5 crash on launch on release-21.05
Date: Fri, 28 May 2021 04:59:54 +0000
Message-ID: <124365.c850131545@nixpkgs.nixlore.dev>
In-Reply-To: <124365@nixpkgs.nixlore.dev>
References: <124365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124365#issuecomment-850131545
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `qqc2-desktop-style` in the global environment? Add it if it isn't.

Can you check if `QT_QUICK_CONTROLS_STYLE` is set?

If it is, unset it and launch `systemsettings5`.

If it isn't, try setting it to `org.kde.desktop` 

Any difference?
