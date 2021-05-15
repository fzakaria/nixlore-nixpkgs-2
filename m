From: "ahdyt" <ahdyt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Sat, 15 May 2021 06:39:37 +0000
Message-ID: <91218.c841610245@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-841610245
X-GitHub-Login: ahdyt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For Sway users: While working on a PR I've noticed [emersion/xdg-desktop-portal-wlr@884a2e8](https://github.com/emersion/xdg-desktop-portal-wlr/commit/884a2e808e390a75137d68efe14521e2db38bc8e). I guess this might be the reason why it required hacks like running `xdg-desktop-portal -v -r`. I've added that to my PR #123034 and with that I didn't need to execute/restart anything manually. Feel free to test/reproduce (either need to copy the `XDG_CURRENT_DESKTOP` to your Sway configuration or add `include /etc/sway/config.d/*` which we've only added recently in #122605) and feedback is welcome.

Can't wait to have this in the nixos documentation, so that people can follow just easily, not everyone following from the beginning, and yes, without the hack to restart the portal ofc.
