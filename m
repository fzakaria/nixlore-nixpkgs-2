From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Evolution ews: wrap evolution and evolution data server, fix nixos module.
Date: Sun, 17 Jan 2021 10:11:49 +0000
Message-ID: <103135.c761765644@nixpkgs.nixlore.dev>
In-Reply-To: <103135@nixpkgs.nixlore.dev>
References: <103135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103135#issuecomment-761765644
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasj19 : you must ensure that you have installed no other software depending on evolution-data-server. This includes gnome-calendar for example. Also, because evolution-data-server has long running processes launched with ~systemd~ dbus, you should log out and login again after having activated the options in the module.

Edit sorry dasj for the wrong ping.
