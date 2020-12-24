From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-wayland: fix ScreenCast #106812
Date: Thu, 24 Dec 2020 23:26:13 +0000
Message-ID: <106815.c751129627@nixpkgs.nixlore.dev>
In-Reply-To: <106815@nixpkgs.nixlore.dev>
References: <106815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106815#issuecomment-751129627
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone have a more complete config they are willing to share?

Hmm, i think, somewhere i read about the `exec sway` being the key to getting screencasting with Firefox on `sway` to work, in contrast to starting it via any displaymanager (but i could be remembering wrong).

Also, i do have these two lines at the end of my `~/.config/sway/config` file
```
  exec systemctl --user import-environment
  exec systemctl --user start graphical-session.target
```
-- edit Oh, and i hope you did notice the expandable \<details\> markup above?
