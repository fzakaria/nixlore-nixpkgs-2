From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Studio: `bwrap: Can't find source path /System: No such file or directory`
Date: Mon, 07 Dec 2026 22:15:32 +0000
Message-ID: <112045.c7497835863@nixpkgs.nixlore.dev>
In-Reply-To: <112045@nixpkgs.nixlore.dev>
References: <112045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112045#issuecomment-7497835863
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reporter found the cause, see this [comment](https://github.com/NixOS/nixpkgs/issues/112045#issuecomment-774317959): Windows' btrfs driver had created `$RECYCLE.BIN` and `System Volume Information` on the filesystem. This is not a nixpkgs bug.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
