From: "RicArch97" <RicArch97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: gldriverquery segfaults
Date: Sun, 06 Aug 2023 02:52:09 +0000
Message-ID: <234839.c1666688396@nixpkgs.nixlore.dev>
In-Reply-To: <234839@nixpkgs.nixlore.dev>
References: <234839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234839#issuecomment-1666688396
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after some more testing on Fedora 38 on Gnome Wayland, i still saw the gldriverquery crash. Turns out, as can also be seen in the stacktrace, that this is an issue with SDL Wayland. If you launch Steam like
```
SDL_VIDEODRIVER=x11 steam
```
Then there's no gldriverquery crash. At least for me.
