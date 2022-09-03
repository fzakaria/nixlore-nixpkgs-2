From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Switch to lucid as the default toolkit
Date: Sat, 03 Sep 2022 10:15:04 +0000
Message-ID: <189543.c1236089815@nixpkgs.nixlore.dev>
In-Reply-To: <189543@nixpkgs.nixlore.dev>
References: <189543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189543#issuecomment-1236089815
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer that we simply expose `emacs-lucid` for now, allowing us to have a cache for those that want, but doesn't make it the default yet. A few reasons for this:

- As already said, this is a regression for anyone that is starting Emacs for the first time since it affect the menus. I think it is still important for new Emacs users to have the best experience they can get as possible (even if Emacs is not nice to look/use anyway for a first time user)
- I used the GTK port for a long time and none of the issues that affects it ever affect me. I know some people that few things like Emacs daemon is really important, but generally those people are already advanced Emacs users and once they get there they can switch toolkits themselves
- I eventually expect that we switch to the PGTK port as default because even on X11 I find that it works much better than the old GTK2/3 port. Yeah, this may not happen once Emacs 29 is released since it seems that the port is really bug right now, but I expect most of the bugs to be ironed out once a stable release is made and this port has more attention from users (or maybe not, someone can dream)
