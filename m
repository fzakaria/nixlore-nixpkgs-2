From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add gdk-pixbuf support to libavif
Date: Mon, 07 Dec 2026 19:12:32 +0000
Message-ID: <102063.c7493263670@nixpkgs.nixlore.dev>
In-Reply-To: <102063@nixpkgs.nixlore.dev>
References: <102063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102063#issuecomment-7493263670
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by a38770bd6911 ("libavif: build gdk-pixbuf loader and thumbnailer"): libavif is now built with `-DAVIF_BUILD_GDK_PIXBUF=ON` and ships the loader cache and thumbnailer.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
