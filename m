From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is there suppose to be a dynamic resolved user?
Date: Mon, 07 Dec 2026 22:18:03 +0000
Message-ID: <127851.c7497897617@nixpkgs.nixlore.dev>
In-Reply-To: <127851@nixpkgs.nixlore.dev>
References: <127851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127851#issuecomment-7497897617
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by PR #102924 ("nixos/systemd-resolved: fix incorrect user"), which renamed the user to systemd-resolve. The reporter was on a release without it.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
