From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Any version of Steam Proton past version 5.0-10 causes games to not launch.
Date: Fri, 23 Dec 2022 16:26:08 +0000
Message-ID: <207374.c1364097625@nixpkgs.nixlore.dev>
In-Reply-To: <207374@nixpkgs.nixlore.dev>
References: <207374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207374#issuecomment-1364097625
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have noticed that you are using wayland and it seems for me that you are enforcing wayland renderer in your home variables by setting SDL_VIDEODRIVER to wayland.
For me i need to either set SDL_VIDEODRIVER to x11 for linux natives and SDL_VIDEODRIVER to windib in case proton is using SDL.
If i am not doing that and letting it pick wayland it also just crashes the game for me.
You could check if that fixes your game also.
