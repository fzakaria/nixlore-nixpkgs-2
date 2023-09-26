From: "skeet70" <skeet70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode.fhs: won't start first time
Date: Tue, 26 Sep 2023 15:51:37 +0000
Message-ID: <246509.c1735824247@nixpkgs.nixlore.dev>
In-Reply-To: <246509@nixpkgs.nixlore.dev>
References: <246509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246509#issuecomment-1735824247
X-GitHub-Login: skeet70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [This workaround](https://www.reddit.com/r/swaywm/comments/16g5mug/vscode_crashes_in_wayland/k079b1w/) seems to fix it for me, at the expense of having a title bar that I don't want.
> 
> Setting `"window.titleBarStyle" = "custom";`works for me as a workaround.
> 
> But it will crash as soon as I open a second window.

Same fix and crashes when I open a second window here. From the logs it looks like it's the first window that causes a kill to go out to both after hitting the same missing `libcurl` issue that occurs before applying the `titleBarStyle` workaround. Not sure why it only happens with a second window after the workaround.
