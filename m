From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reference to undefined variable in systemd-boot
Date: Mon, 07 Dec 2026 22:22:28 +0000
Message-ID: <153362.c7498001452@nixpkgs.nixlore.dev>
In-Reply-To: <153362@nixpkgs.nixlore.dev>
References: <153362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153362#issuecomment-7498001452
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since PR #251637 ("systemd-boot-builder: use new builtin typing style"), systemd-boot-builder.py passes `profile` explicitly to every function, so no out-of-scope reference is left.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
