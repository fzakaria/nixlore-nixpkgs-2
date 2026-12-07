From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/borgbackup: If the activation-script populates $HOME, .config is created with root as owner.
Date: Mon, 07 Dec 2026 22:14:29 +0000
Message-ID: <107330.c7497810666@nixpkgs.nixlore.dev>
In-Reply-To: <107330@nixpkgs.nixlore.dev>
References: <107330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107330#issuecomment-7497810666
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by PR #301942 ("nixos/borgbackup: fix directory ownership regression").

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
