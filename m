From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu-primehack: init at 1.0.5
Date: Wed, 17 Nov 2021 12:27:00 +0000
Message-ID: <145199.c971532832@nixpkgs.nixlore.dev>
In-Reply-To: <145199@nixpkgs.nixlore.dev>
References: <145199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145199#issuecomment-971532832
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this, having both PrimeHack and regular Dolphin installed makes only one of them visible.
In the [AUR version of the package](https://aur.archlinux.org/packages/dolphin-emu-primehack-git/) conflicts with regular Dolphin, but I don't think it should be the same here on nixpkgs:
> Though, in my PR I removed the "new" Dolphin executable and .desktop file because there is little point to have both stable and beta versions of Dolphin installed.
In this case, PrimeHack is a fork that has a completely different goal from the original, so having both Dolphin and PrimeHack installed makes sense, so this _should_ have a new executable name and .desktop (as long as the old ones are removed/hidden).
(Just a thing I was thinking, I am not the one who has the say on that)
