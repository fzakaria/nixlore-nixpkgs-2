From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Mon, 10 May 2021 15:32:58 +0000
Message-ID: <91218.c836845584@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-836845584
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @chaoflow that's unfortunately Sway specific (`xdg-desktop-portal-wlr ... [ERROR] - wayland: failed to connect to display`), see [#119445 (comment)](https://github.com/NixOS/nixpkgs/issues/119445#issuecomment-820507505).
> 
> tl;dr: Adding both `exec dbus-update-activation-environment WAYLAND_DISPLAY` and `exec systemctl --user import-environment WAYLAND_DISPLAY` to your Sway configuration should fix it but we don't (yet) have a proper solution for Nixpkgs.

@primeos Thanks. With that xdg-desktop-portal-wlr is started again. However, screen sharing is still broken. That's #121678
