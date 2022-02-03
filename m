From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: screen unlocking broken by recent pam changes (in most lockers)
Date: Thu, 03 Feb 2022 14:25:49 +0000
Message-ID: <157112.c1029042867@nixpkgs.nixlore.dev>
In-Reply-To: <157112@nixpkgs.nixlore.dev>
References: <157112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157112#issuecomment-1029042867
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found [this issue ticket](https://github.com/NixOS/nixpkgs/issues/143365) which helped fix it for me.
> 
> Since I install swaylock (and sway) through home-manager, I just went with the `security.pam.services` route.

My issue has only worsened, however... I'll debug it closer later when I get a chance, but I can no longer unlock `swaylock`. Even with the abovementioned work-around.

I now have to log into another TTY and kill swaylock from there. Would you prefere I don't continue this in this issue?
