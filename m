From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway (1.6) / wlroots (0.13.0) broke screen sharing and gnome3 pinentry popups
Date: Thu, 15 Apr 2021 08:58:33 +0000
Message-ID: <119445.c820252102@nixpkgs.nixlore.dev>
In-Reply-To: <119445@nixpkgs.nixlore.dev>
References: <119445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119445#issuecomment-820252102
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just noticed that on sway 1.6 my firefox launches in XWayland and not in Wayland mode.

Something seems to be very fishy with how environment variables are handled here.

EDIT: I may have started that instance of Firefox by cliking a link from something running in Xwayland (slack). So I wouldn't care about that for now.
