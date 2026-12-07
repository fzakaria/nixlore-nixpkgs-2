From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/system/boot/binfmt: systemd-binfmt does not have a reload trigger on /etc/binfmt.d/nixos.conf
Date: Mon, 07 Dec 2026 22:18:32 +0000
Message-ID: <136499.c7497909254@nixpkgs.nixlore.dev>
In-Reply-To: <136499@nixpkgs.nixlore.dev>
References: <136499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136499#issuecomment-7497909254
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by PR #199806 ("nixos/binfmt: restart systemd-binfmt when registrations change").

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
