From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 31 Dec 2020 07:15:34 +0000
Message-ID: <102547.c752873040@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-752873040
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With regards to GNOME, you can convince it to work.

To get the notification icon working, you can just do a gnome reset (enter `r` in the alt+f2 menu)
To get the media keys working `systemctl --user restart org.gnome.SettingsDaemon.MediaKeys.target`

Seems like there is some sort of race condition at session-startup perhaps?
