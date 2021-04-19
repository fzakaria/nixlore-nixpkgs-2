From: "ulysses4ever" <ulysses4ever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Mon, 19 Apr 2021 00:53:10 +0000
Message-ID: <91218.c822101071@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-822101071
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add a datapoint here: I use Firefox and screen sharing on sway (nixos-unstable) does not work ootb, but suggested by @primeos "hack" (`/path/to/xdg-desktop-portal -v -r`) works -- thanks a lot, @primeos! (I spent hell a lot of time before found this). I also seem to have to restart the portal-wlr and portal services first: after logining in sway I have portal-wlr dead for some reason (after a manual restart it's ok), and because of that portal has some issues (again, after restarting both, seem to work ok).

 Needless to say, I would be very grateful if someone could fix this.
