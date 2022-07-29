From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flameshot clipboard doesn't work in sway.
Date: Fri, 29 Jul 2022 16:38:46 +0000
Message-ID: <181759.c1199705222@nixpkgs.nixlore.dev>
In-Reply-To: <181759@nixpkgs.nixlore.dev>
References: <181759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181759#issuecomment-1199705222
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling wayland clipboard compilation flag helps, at least on KDE: https://github.com/flameshot-org/flameshot/issues/2848#issuecomment-1199643659

What's the best way to incorporate it upstream? I'm not sure we want to incorporate `kguiaddons` verbatim for everyone including GNOME users?
