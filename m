From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DaVinci Resolve Studio 18 Beta
Date: Wed, 15 Feb 2023 22:24:52 +0000
Message-ID: <169901.c1432142994@nixpkgs.nixlore.dev>
In-Reply-To: <169901@nixpkgs.nixlore.dev>
References: <169901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169901#issuecomment-1432142994
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really a solution, but a temporary workaround. You can run Resolve using [distrobox](https://github.com/89luca89/distrobox) or [this container script for DaVinci](https://github.com/fat-tire/resolve) (personally, I use distrobox - Arch and working fine). AUR packages should work, but I prefer zip from blackmagic, so to install, I switched to tty and `distrobox enter Arch` ⇾ `sudo ./DaVinci* -i` (graphical installer didn't work in my case).
