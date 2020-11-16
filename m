From: "danshick" <danshick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal 1.8.0 crashing (under Sway?)
Date: Mon, 16 Nov 2020 18:46:37 +0000
Message-ID: <101297.c728253231@nixpkgs.nixlore.dev>
In-Reply-To: <101297@nixpkgs.nixlore.dev>
References: <101297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101297#issuecomment-728253231
X-GitHub-Login: danshick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe related: [emersion/xdg-desktop-portal-wlr#68](https://github.com/emersion/xdg-desktop-portal-wlr/issues/68)

I don't think so. We're not seeing any segfault in xdp. Seems instead pipewire is crashing, and xdpw exits if it cannot connect to pipewire.

Edit: not a pipewire crash either, a masked systemd service
