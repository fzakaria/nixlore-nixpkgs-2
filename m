From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: session crash when try to resume from suspend
Date: Wed, 10 Mar 2021 18:58:46 +0000
Message-ID: <115771.c795914336@nixpkgs.nixlore.dev>
In-Reply-To: <115771@nixpkgs.nixlore.dev>
References: <115771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115771#issuecomment-795914336
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the wacom component fails. The difficulty is the pantheon uses a forked (and older) version of both mutter and g-s-d. In future versions the need for the g-s-d fork has been eliminated, but the necessity for a mutter fork is still there. They often lag behind and we should accept that. Only real difference that could be made for that situation is a dev for gala to follow newest mutter versions. Lately they've been making a more concerted effort to follow them, but realistically mutter dev is annoying for anyone but GNOME :grin: 

> Source: https://blog.elementary.io/platform-changes-in-elementary-os-6/
> 
> Might that fix it? How is your plan to upgrade to elementary 6?

So, locally in my fork I'm using some things from master. Mostly the new screenlocker and *newer* mutter+g-s-d versions.
The situation with elementary 6's Pantheon is there are **soo** many changes and they're all great. Continuing to surpass their prior releases is their specialty :grin: Long term issues that I've wanted fixed for a while have been resolved on master and much more... It will probably take a good amount of work to fully inspect how the new version functions on NixOS, and I haven't had the dedication to follow it lately.
