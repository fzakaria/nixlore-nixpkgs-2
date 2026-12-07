From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swaylock isn't added to `/etc/pam.d` by default
Date: Mon, 07 Dec 2026 23:19:47 +0000
Message-ID: <143365.c7499283729@nixpkgs.nixlore.dev>
In-Reply-To: <143365@nixpkgs.nixlore.dev>
References: <143365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143365#issuecomment-7499283729
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

security.pam.services.swaylock is now set by the shared wayland-session module (c7bd5289d672), which the river module imports.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
