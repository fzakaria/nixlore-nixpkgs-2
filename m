From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: umount fails for davfs
Date: Mon, 07 Dec 2026 19:13:28 +0000
Message-ID: <103683.c7493285304@nixpkgs.nixlore.dev>
In-Reply-To: <103683@nixpkgs.nixlore.dev>
References: <103683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103683#issuecomment-7493285304
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by #122455 (7e794a1da27d): the davfs2 module now provides a setuid wrapper for `umount.davfs`, and the package is patched to call the wrapped `umount`.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
