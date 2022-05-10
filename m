From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Tue, 10 May 2022 08:55:21 +0000
Message-ID: <164163.c1122117221@nixpkgs.nixlore.dev>
In-Reply-To: <164163@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#issuecomment-1122117221
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke signal-desktop.

Recently I get
``
[5036:0510/101840.222112:FATAL:platform_selection.cc(45)] Invalid ozone platform: wayland}}
fish: Job 1, 'signal-desktop' terminated by signal SIGTRAP (Trace or breakpoint trap)
``
when trying to start `signal-desktop`. I am on `xmonad` (Xorg).

_Originally posted by @xaverdh in https://github.com/NixOS/nixpkgs/issues/158175#issuecomment-1122097577_

This https://github.com/NixOS/nixpkgs/blob/f419dc5763c2b3c5580e396dea065b6d8b58ee27/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix#L126 does not work as it used to with the binary wrapper?
