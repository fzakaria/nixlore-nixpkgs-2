From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: 0.10.4 -> unstable-2022-09-06
Date: Thu, 22 Sep 2022 22:51:57 +0000
Message-ID: <176895.c1255636232@nixpkgs.nixlore.dev>
In-Reply-To: <176895@nixpkgs.nixlore.dev>
References: <176895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176895#issuecomment-1255636232
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ok, I bumped it to the latest git code. It seems to have new Plasma features support, like accent colour, as well as Wayland thingies. I haven't tested this with Wayland, but it works with X11 just fine.
> 
> I'm using latte-dock 0.10.4, right click the dock and choose `Add widget` crashes latte-dock, and I can't use left-click to open a new application instance.
> 
> I wonder if these problems still exist on the latest version？

No idea, I haven't had this problem with 0.10.4 either. But you could try to clear the QML cache by running `latte-dock -r --cc`.
