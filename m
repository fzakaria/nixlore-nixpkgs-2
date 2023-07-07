From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Fri, 07 Jul 2023 23:01:42 +0000
Message-ID: <160923.c1626345492@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1626345492
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to drop in here and note that `xdgOpenUsePortal` completely breaks `xdg-open` on my system. With it enabled, something as simple as `xdg-open https://google.com/` fails to open up firefox, despite `xdg-mime query default x-scheme-handler/https` and `xdg-settings get default-web-browser` both reporting `firefox.desktop`.

I tried to debug it, but honestly there's just no error or debug messages that I could find that led me in the right direction.

As a note, I am using Sway. I'm not sure if there's some startup commands I need to add to get it working properly.
