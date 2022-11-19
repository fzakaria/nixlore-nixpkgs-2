From: "svobot" <svobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus navigates folders very slowly and ignores theming
Date: Sat, 19 Nov 2022 23:26:59 +0000
Message-ID: <197188.c1320991409@nixpkgs.nixlore.dev>
In-Reply-To: <197188@nixpkgs.nixlore.dev>
References: <197188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197188#issuecomment-1320991409
X-GitHub-Login: svobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm also experiencing this issue, my view turns empty, but there is no "Loading..." status message. My Adwaita-themed mouse cursor has the spin wheel though. While waiting for the folder view to populate, `btop` is reporting a CPU spike on a command: `/nix/store/niilird1fzdny4w6rmc0agw2gnm7dh9z-dbus-1.14.4/bin/dbus-daemon --session --address=systemd: --nofork --nopidfile --systemd-activation --syslog-only`. Hope this can be helpful.
