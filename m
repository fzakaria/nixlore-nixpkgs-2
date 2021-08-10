From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] betterlockscreen 3.2.0 -> 4.0.0
Date: Tue, 10 Aug 2021 19:45:52 +0000
Message-ID: <133404.c896269915@nixpkgs.nixlore.dev>
In-Reply-To: <133404@nixpkgs.nixlore.dev>
References: <133404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133404#issuecomment-896269915
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, this doesn't look like it works if i have `i3lock` also installed: here's a relevant bit from `bin/betterlockscreen`:
> 
> ```shell
>     if ! cmd_exists "i3lockcolor_bin" && cmd_exists "i3lock"; then
>         i3lockcolor_bin="i3lock"
>     fi
> ```
> 
> where I think it means to say `cmd_exists "$i3lockcolor_bin`... currently it's going to replace that with `i3lock` since no package provides `i3lockcolor_bin`.

It's really wanted that way because Arch Linux populates i3lock-color as i3lock and this caused a high support come up...
