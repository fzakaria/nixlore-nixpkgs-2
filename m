From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Fri, 10 Dec 2021 23:12:38 +0000
Message-ID: <102547.c991365278@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-991365278
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pipewire when auto started by dbus (I think?) cant access my sound card, I have to kill it and then use systemctl to start it again to get my audio working, I think starting pipewire from a terminal also has similar issues.

I also converted my pulseaudio script over with this: https://gist.github.com/a5cc07b6e70dadde5a35af0c349ae096
