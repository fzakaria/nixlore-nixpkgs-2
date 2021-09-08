From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Wed, 08 Sep 2021 15:12:51 +0000
Message-ID: <131618.c915327700@nixpkgs.nixlore.dev>
In-Reply-To: <131618@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#issuecomment-915327700
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `systemctl --user` commands fail
>
> ```
> [yuka@mari:~]$ sudo systemctl --user start schildichat.service 
> Failed to connect to bus: $DBUS_SESSION_BUS_ADDRESS and $XDG_RUNTIME_DIR not defined (consider using --machine=<user>@.host --user to connect to bus of other user)
> 
> [yuka@mari:~]$ sudo systemctl --machine=yuka@.host --user start schildichat.service 
> 
> [yuka@mari:~]$ 
> ```
Don't you normally run this without sudo?
