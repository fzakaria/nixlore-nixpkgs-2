From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux term info isn't defined on mac, so default tmux package has unexpected behavior
Date: Sat, 03 Dec 2022 08:28:57 +0000
Message-ID: <204144.c1336113338@nixpkgs.nixlore.dev>
In-Reply-To: <204144@nixpkgs.nixlore.dev>
References: <204144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204144#issuecomment-1336113338
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could compile tmux on macos with the older term.

Maybe on Linux too. Older Linux distros have no support for "tmux-256color".
Right now, I use `tmux.conf` to resolve this issue.
```
set -g default-terminal "xterm-256color"
```
