From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.mutter: 3.36.4 -> 3.36.5
Date: Sun, 23 Aug 2020 14:43:17 +0000
Message-ID: <95474.c678782756@nixpkgs.nixlore.dev>
In-Reply-To: <95474@nixpkgs.nixlore.dev>
References: <95474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95474#issuecomment-678782756
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried a few things without real success:
- waiting on `gnome-session.target`
- waiting on `gnome-session-initialized.target`
- and waiting on `dbus.service/socket`

The test have been passing on hydra now, but it's fairly annoying that it isn't consistent.

We could perhaps just install an autostart file for gnome-terminal, that might be more robust?
