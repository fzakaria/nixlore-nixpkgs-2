From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TZDIR is not set when starting processes in KDE Plasma
Date: Sun, 12 Jan 2025 22:31:49 +0000
Message-ID: <248358.c2585944410@nixpkgs.nixlore.dev>
In-Reply-To: <248358@nixpkgs.nixlore.dev>
References: <248358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248358#issuecomment-2585944410
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no problem with the digital clock widget itself. But if you want to view appointments from your calendar, you have to add the PIM addons pack (`kdepim-addons`) to various environment variables of the `plasmashell` service. Also see [my config](https://github.com/Keksgesicht/nixos-config/blob/f3235ce1a568cca77e2097458e2850320cc03fec/desktop/kde-plasma.nix#L65C1-L87C5) for more.

This issue here is unrelated and seems to be fixed. Only tested with merkuro calendar at the moment.
