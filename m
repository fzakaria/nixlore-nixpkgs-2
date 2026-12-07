From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken package blockbook blocks building options docs via its service module
Date: Mon, 07 Dec 2026 22:20:45 +0000
Message-ID: <127042.c7497961811@nixpkgs.nixlore.dev>
In-Reply-To: <127042@nixpkgs.nixlore.dev>
References: <127042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127042#issuecomment-7497961811
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The blockbook-frontend module now uses `mkPackageOption` with literal default texts, so building the options documentation no longer evaluates the broken package.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
