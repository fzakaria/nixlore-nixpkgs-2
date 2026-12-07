From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samba installed and zed running by default (even without using zfs)
Date: Mon, 07 Dec 2026 23:17:00 +0000
Message-ID: <172637.c7499223982@nixpkgs.nixlore.dev>
In-Reply-To: <172637@nixpkgs.nixlore.dev>
References: <172637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172637#issuecomment-7499223982
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zfs no longer depends on samba (bd4128c317ac, "zfs: reduce closure size"), and the ZED configuration is only applied when ZFS support is enabled (nixos/modules/tasks/filesystems/zfs.nix).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
