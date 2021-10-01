From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notifications and other popups are treated like "normal" windows on Plasma Wayland
Date: Fri, 01 Oct 2021 15:55:37 +0000
Message-ID: <118650.c932350655@nixpkgs.nixlore.dev>
In-Reply-To: <118650@nixpkgs.nixlore.dev>
References: <118650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118650#issuecomment-932350655
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm several other plasma wayland issues I was experiencing got fixed by #139537 :
- blur on plasmoids, panel, yakuake/konsole are working again; before, I was only getting normal transparency and no blur
- some other plasmoids popups besides notifications were also stealing focus and having an entry on taskbar, including launcher
- volume/brightness HUD were also stealing focus, and were always localized on the top-left corner of the screen; they now appear in the center, as on X11
