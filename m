From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akonadi Does Not Work
Date: Tue, 15 Feb 2022 22:50:06 +0000
Message-ID: <160145.c1040876048@nixpkgs.nixlore.dev>
In-Reply-To: <160145@nixpkgs.nixlore.dev>
References: <160145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160145#issuecomment-1040876048
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * How do you start your X session?

`services . xserver . displayManager . defaultSession = "plasmawayland"`

> * Do you use `services.xserver.desktopManager.plasma5.runUsingSystemd = true;` in your NixOS configuration?

During my blind attempts to find a solution I did enable the option and left it enabled, because it changed nothing.

> * Do you have any custom application starts in your `~/.{profile,bashrc,zshrc,...}`?

KDE System Settings Autorun lists "PulseEffects" and "EasyEffects".

I never edit the *rc and profile files.
