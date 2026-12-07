From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing dependencies for qmk
Date: Mon, 07 Dec 2026 22:19:23 +0000
Message-ID: <134530.c7497929689@nixpkgs.nixlore.dev>
In-Reply-To: <134530@nixpkgs.nixlore.dev>
References: <134530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134530#issuecomment-7497929689
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by PR #130847 ("qmk: add all dependencies required for normal operation"). The udev rules are available through `hardware.keyboard.qmk.enable`.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
