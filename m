From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd.luks.devices.<dev>.fallbackToPassword IS NOT USED if the wrong keyfile is provided
Date: Mon, 07 Dec 2026 22:16:27 +0000
Message-ID: <115982.c7497858725@nixpkgs.nixlore.dev>
In-Reply-To: <115982@nixpkgs.nixlore.dev>
References: <115982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115982#issuecomment-7497858725
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scripted stage 1 was removed in PR #573038 ("nixos/luksroot: Drop scripted stage 1"). `boot.initrd.luks.fallbackToPassword` is now a removed option.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
