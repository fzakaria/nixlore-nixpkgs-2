From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect assertion for vault storagePath
Date: Mon, 07 Dec 2026 22:20:54 +0000
Message-ID: <125581.c7497964984@nixpkgs.nixlore.dev>
In-Reply-To: <125581@nixpkgs.nixlore.dev>
References: <125581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125581#issuecomment-7497964984
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by PR #181939 ("vault: fix assertions when raft backend is used"): the module accepts file or raft storage.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
