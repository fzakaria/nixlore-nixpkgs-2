From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TZDIR is not set when starting processes in KDE Plasma
Date: Thu, 12 Dec 2024 07:30:50 +0000
Message-ID: <248358.c2538017489@nixpkgs.nixlore.dev>
In-Reply-To: <248358@nixpkgs.nixlore.dev>
References: <248358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248358#issuecomment-2538017489
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue is causing the clock in the taskbar to not work.  At first glance it looks like a regression of #143272; I see `--environment TZDIR=/etc/zoneinfo` being passed to kwin_wayland, but TZDIR is not set in the kwin_wayland environment.
