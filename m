From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 1.14.3 -> 1.14.4
Date: Sun, 21 Jun 2020 15:53:28 +0000
Message-ID: <91204.c647145773@nixpkgs.nixlore.dev>
In-Reply-To: <91204@nixpkgs.nixlore.dev>
References: <91204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91204#issuecomment-647145773
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Any particular reason this is sorted below servers/home-assistant?
> 
> This used to be very tailored to Home Assistant. Maybe we should move it.

Moved to `pkgs/tools/misc/esphome`, it's the place where `esptool` resides.
