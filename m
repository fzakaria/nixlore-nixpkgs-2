From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/steam-fhs: add gnome2.pango
Date: Tue, 01 Feb 2022 18:05:30 +0000
Message-ID: <157620.c1027135271@nixpkgs.nixlore.dev>
In-Reply-To: <157620@nixpkgs.nixlore.dev>
References: <157620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157620#issuecomment-1027135271
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't seem to work for me... Also, I don't know how FHS works, but isn't `gnome.pango2` supposed to be placed in `multiPkgs` and not in `targetPkgs`?
> 
> Anyway, now it seems to fail with missing `librendersystemgl.so`:
> 
> ```
> Setting breakpad minidump AppID = 373300
>  failed to dlopen "/data/SteamLibrary/steamapps/common/dota 2 beta/game/bin/linuxsteamrt64/librendersystemgl.so" error=libudev.so.0: cannot open shared object file: No such file or directory
>  failed to dlopen "librendersystemgl.so" error=libudev.so.0: cannot open shared object file: No such file or directory
> ```

Multipkgs is if you want it built for both 32bit and 64bit version. But it's also annoying in that now you need to build the 32bit version. For most games this shouldn't be an issue
