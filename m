From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tonelib-gfx: 4.6.6 -> 4.7.0
Date: Wed, 20 Oct 2021 05:28:33 +0000
Message-ID: <142259.c947340923@nixpkgs.nixlore.dev>
In-Reply-To: <142259@nixpkgs.nixlore.dev>
References: <142259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142259#issuecomment-947340923
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why keep 2 binar
> 
> I want to keep the original binary name `ToneLib-GFX` because we as package maintainers are not supposed to rename programs, and because this name is used in the .desktop file. I am keeping `tonelib-gfx` because you have added it and because it is easier to type. Note that it's a symlink and not a copy, so it does not take disk space.
> 
> > I used $TMP to do not fill in the garbage.
> 
> What do you mean? What garbage? The build directory (`.`) is temporary and should be used for temporary files. Many packages in Nixpkg run either `dpkg -x $src $out` or `dpkg -x $src .` (or dpkg-deb instead of dpkg).
> 

I wanted to say that it is not necessary in principle to leave the second binary, and with the help of $TMP it can be achieved, well, just so good. Use unpackСmd. And everything will be perfect.
