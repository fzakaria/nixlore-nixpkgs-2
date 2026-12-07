From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shells installed via Nix are not included in `/etc/shells`
Date: Mon, 07 Dec 2026 23:19:03 +0000
Message-ID: <127924.c7499268541@nixpkgs.nixlore.dev>
In-Reply-To: <127924@nixpkgs.nixlore.dev>
References: <127924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127924#issuecomment-7499268541
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed by 093f354a1777: setting a user's shell now requires the matching programs.<shell>.enable, which adds it to /etc/shells.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
