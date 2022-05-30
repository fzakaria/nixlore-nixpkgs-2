From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popcorntime: init at 0.4.9
Date: Mon, 30 May 2022 16:39:23 +0000
Message-ID: <168121.c1141337732@nixpkgs.nixlore.dev>
In-Reply-To: <168121@nixpkgs.nixlore.dev>
References: <168121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168121#issuecomment-1141337732
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timjrd Added you as a co-author in the commit.
Updated the ext-player patch so Popcorntime would also search in `/run/current-system/sw/bin` for external player binaries. This solved the issue for me. It does now detect `mpv` and `vlc` :)
The last thing which is not working is torrent downloading itself. At least it crashes after a few seconds trying to download a file.
I have to check if it does work on your branch. Maybe it is related to the newer nwjs version ...
