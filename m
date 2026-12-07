From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ledger-Live-Desktop crashes when opening filepicker without gtk deps
Date: Mon, 07 Dec 2026 22:14:01 +0000
Message-ID: <106733.c7497799549@nixpkgs.nixlore.dev>
In-Reply-To: <106733@nixpkgs.nixlore.dev>
References: <106733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106733#issuecomment-7497799549
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file picker crashed because no GSettings schemas were available. The AppImage FHS environment ships gsettings-desktop-schemas since PR #161739 ("appimage: add gsettings-desktop-schemas, hicolor-icon-theme to the fhs"), and ledger-live-desktop is built with that wrapper.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
