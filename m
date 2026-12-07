From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUKS authentication with Yubikey FDE creates a broken key for next boot
Date: Mon, 07 Dec 2026 22:18:10 +0000
Message-ID: <141786.c7497900793@nixpkgs.nixlore.dev>
In-Reply-To: <141786@nixpkgs.nixlore.dev>
References: <141786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141786#issuecomment-7497900793
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scripted stage 1 was removed in PR #573038 ("nixos/luksroot: Drop scripted stage 1"). The LUKS YubiKey options are now removed options.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
