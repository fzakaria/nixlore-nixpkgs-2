From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: codesign_allocate not found
Date: Mon, 07 Dec 2026 23:16:24 +0000
Message-ID: <148189.c7499210614@nixpkgs.nixlore.dev>
In-Reply-To: <148189@nixpkgs.nixlore.dev>
References: <148189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148189#issuecomment-7499210614
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by #238323 (merged 2023-08-02): signingUtils now calls codesign_allocate by absolute path from cctools.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
