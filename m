From: "dxmh" <dxmh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Wed, 29 Jun 2022 08:09:32 +0000
Message-ID: <153665.c1169667521@nixpkgs.nixlore.dev>
In-Reply-To: <153665@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#issuecomment-1169667521
X-GitHub-Login: dxmh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity, does dynamic resolution work for others on i3, or is it universally not working for any DE on NixOS? (AFK so I cant provide prlcc logs right now)

Dynamic resolution does not currently work for me with Xorg and dwm. 

(For what it’s worth, my workaround is to run `xrandr --output Virtual-1 --preferred` whenever Parallels' window is resized. I have this mapped to a keybinding for convenience.)
