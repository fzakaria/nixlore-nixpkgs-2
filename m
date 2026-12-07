From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cinnamon module conflicts with the KDE theme manager
Date: Mon, 07 Dec 2026 23:18:09 +0000
Message-ID: <154808.c7499248978@nixpkgs.nixlore.dev>
In-Reply-To: <154808@nixpkgs.nixlore.dev>
References: <154808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154808#issuecomment-7499248978
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Cinnamon module no longer sets any Qt platform theme or style (qgnomeplatform dropped in ddd4973ddb88), so it no longer overrides KDE theming.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
