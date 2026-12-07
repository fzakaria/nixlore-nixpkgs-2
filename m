From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd: Unable to load host key, empty file
Date: Mon, 07 Dec 2026 22:19:53 +0000
Message-ID: <98842.c7497941116@nixpkgs.nixlore.dev>
In-Reply-To: <98842@nixpkgs.nixlore.dev>
References: <98842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98842#issuecomment-7497941116
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by PR #141258 ("nixos/ssh: take care not to accept empty host key files"): empty host key files are now regenerated.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
