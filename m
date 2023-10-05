From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpaperd will not start, and presents no output
Date: Thu, 05 Oct 2023 00:29:30 +0000
Message-ID: <259086.c1747842781@nixpkgs.nixlore.dev>
In-Reply-To: <259086@nixpkgs.nixlore.dev>
References: <259086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259086#issuecomment-1747842781
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hold up... I just noticed this when I pasted it into the issue...

`statx(AT_FDCWD, "/home/dustin/.config/wpaperd/wpaperd.conf", AT_STATX_SYNC_AS_STAT, STATX_ALL, 0x7ffd6c6b40a0) = -1 ENOENT (No such file or directory)`

But the home manager module created `/home/dustin/.config/wpaperd/wallpaper.toml`

Will `wpaperd` look for both of those files, or just `/home/dustin/.config/wpaperd/wpaperd.conf`?

*EDIT* - [checked upstream](https://github.com/danyspin97/wpaperd#wallpaper-configuration) and it lists the location the home-manager module created.

So I am still stumped.
