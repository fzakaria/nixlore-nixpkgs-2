From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Thu, 20 Jan 2022 16:12:50 +0000
Message-ID: <147557.c1017669287@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-1017669287
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before, NIXOS_OZONE would just enable ozone under wayland when defined, but now it's made so you can say which platform it should use (I only know of wayland). So then it would need to be set per envirionment, when you're running under X it should say =X11 or whatever, or not be defined.

This means the user needs to be able to set it somewhere. Where?

Otherwise I think it will be better to revert to =1.
