From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway (1.6) / wlroots (0.13.0) broke screen sharing and gnome3 pinentry popups
Date: Tue, 11 May 2021 19:41:41 +0000
Message-ID: <119445.c839065277@nixpkgs.nixlore.dev>
In-Reply-To: <119445@nixpkgs.nixlore.dev>
References: <119445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119445#issuecomment-839065277
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, to fix this properly we need to find a nice solution for Nixpkgs.

I've looked into that and opened #122605 as a potential fix (though it will only work for new users / when using the default `/etc/sway/config` as we've unfortunately removed `include /etc/sway/config.d/*` until now). Feedback is welcome.
