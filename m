From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nufraw: segmentation fault
Date: Mon, 07 Dec 2026 22:15:11 +0000
Message-ID: <109444.c7497827316@nixpkgs.nixlore.dev>
In-Reply-To: <109444@nixpkgs.nixlore.dev>
References: <109444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109444#issuecomment-7497827316
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nufraw and nufraw-thumbnailer were removed in PR #548855 because their UI depended on the deprecated GTK2 engine; they now throw in aliases.nix.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
