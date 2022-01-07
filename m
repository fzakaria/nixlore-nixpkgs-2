From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome-settings-daemon: pick up correct .wants directories
Date: Fri, 07 Jan 2022 14:45:30 +0000
Message-ID: <153840.r846675725@nixpkgs.nixlore.dev>
In-Reply-To: <153840@nixpkgs.nixlore.dev>
References: <153840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153840#pullrequestreview-846675725
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I took your changes then made a build on my system.
After that I ran `systemctl --user | grep SettingsDaemon` and got 33 lines as you mentioned

Reviewed-by: dasj19 <dasj19@users.noreply.github.com>
