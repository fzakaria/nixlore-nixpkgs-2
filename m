From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS has inconsistent types for environment variables
Date: Mon, 07 Dec 2026 22:17:55 +0000
Message-ID: <128018.c7497894485@nixpkgs.nixlore.dev>
In-Reply-To: <128018@nixpkgs.nixlore.dev>
References: <128018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128018#issuecomment-7497894485
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by PR #208045 ("nixos/environment: fix variables type"): `environment.variables` accepts paths and packages.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
