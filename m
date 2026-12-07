From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scudo memory allocator segfaults when upgrading from 20.09 to 21.05
Date: Mon, 07 Dec 2026 22:20:38 +0000
Message-ID: <127070.c7497958840@nixpkgs.nixlore.dev>
In-Reply-To: <127070@nixpkgs.nixlore.dev>
References: <127070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127070#issuecomment-7497958840
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardened profile, which set scudo as the memory allocator, was removed in PR #501199 ("nixos/profiles: remove hardened").

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
