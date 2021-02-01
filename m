From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Signal-desktop segfault on startup
Date: Mon, 01 Feb 2021 17:49:44 +0000
Message-ID: <111593.c771036181@nixpkgs.nixlore.dev>
In-Reply-To: <111593@nixpkgs.nixlore.dev>
References: <111593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111593#issuecomment-771036181
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, strange... But since I test every update I obviously cannot reproduce this.
`No protocol specified` hint's at a "connection" issue to the X11 server, IIRC.
Is `$DISPLAY` set and does e.g. `xorg.xeyes` run?

**Edit:**
> EDIT: if I install signal directly from my configuration.nix (it is an older version 1.37 since my configuration is lying a bit behind) then it does not segfault.

Oh, that's very strange then...
Other things you could test is running Signal-Desktop via `nix run` / `nix-shell` (and with `--pure`) or try to figure out what's going wrong using `strace`.
