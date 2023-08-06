From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: gldriverquery segfaults
Date: Sun, 06 Aug 2023 13:23:04 +0000
Message-ID: <234839.c1666858896@nixpkgs.nixlore.dev>
In-Reply-To: <234839@nixpkgs.nixlore.dev>
References: <234839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234839#issuecomment-1666858896
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to fix my problem as well, after a lot of tinkering, but I wasn't sure which step exactly was responsible (`SDL_VIDEODRIVER=x11` was one of them). In my case I was using hyprland and followed the instructions here: https://wiki.hyprland.org/Configuring/Environment-variables/#toolkit-backend-variables, and thus had set `SDL_VIDEODRIVER=wayland`)

From my side the issue can be closed.
