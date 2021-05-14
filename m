From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Fri, 14 May 2021 20:51:39 +0000
Message-ID: <91218.c841497403@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-841497403
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Sway users: While working on a PR I've noticed https://github.com/emersion/xdg-desktop-portal-wlr/commit/884a2e808e390a75137d68efe14521e2db38bc8e. I guess this might be the reason why it required hacks like running `xdg-desktop-portal -v -r`. I've added that to my PR #123034 and with that I didn't need to execute/restart anything manually. Feel free to test/reproduce (either need to copy the `XDG_CURRENT_DESKTOP` to your Sway configuration or add `include /etc/sway/config.d/*` which we've only added recently in #122605) and feedback is welcome.
