From: "Maverickzero" <Maverickzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.10.{4,6} -> 5.11.1
Date: Thu, 23 Jun 2022 09:44:33 +0000
Message-ID: <178587.c1164190058@nixpkgs.nixlore.dev>
In-Reply-To: <178587@nixpkgs.nixlore.dev>
References: <178587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178587#issuecomment-1164190058
X-GitHub-Login: Maverickzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It may very well* make a difference. I would try setting XDG_CURRENT_DESKTOP="GNOME" and see if that's better. *: https://github.com/flathub/us.zoom.Zoom/blob/master/zoom.sh#L21
> […](#)
> On Thu, Jun 23 2022 at 02:15:21 -07:00:00, Yuri A. Martinez Falcão ***@***.***> wrote: >> Can you do screen sharing on say, https://meet.webconf.ch/ ? >> > Screen sharing works fine if I use zoom on XWayland or in the > browser. The issue with zoom wayland at this moment for me is that > it still complains about the os. It is as if it does not honor the > ~/.config/zoomus.conf > It might be good to say that I'm on sway, not on Gnome, do you think that it might make a difference? — Reply to this email directly, view it on GitHub, or unsubscribe. You are receiving this because you commented.Message ID: ***@***.***>

That was it! You sir just fixed my zoom screen sharing woes!
